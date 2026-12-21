#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Update the magazine JSON on the "magazine" branch and open a PR into main.

  1. checks there are no uncommitted changes to tracked files
  2. switches to the "magazine" branch (creating it if needed) and brings it up
     to date with origin/magazine and then origin/main, so it is never behind main.
     If a magazine JSON file conflicts, it is dropped and rebuilt from calibre
     (the freshly built file wins); any other conflict stops the run.
  3. runs build_magazines.py, which builds any issue that has no JSON yet
  4. commits the new/changed files in dev/text/magazines
  5. pushes the branch and opens a PR into main (or reuses the open one)
  6. switches back to the branch you started on (unless --stay)

Usage (from anywhere):
    python dev\\scripts\\update_magazines.py
    python dev\\scripts\\update_magazines.py --changed      # also rebuild issues whose EPUB changed
    python dev\\scripts\\update_magazines.py --issue 67     # prefix the commit message with #67
    python dev\\scripts\\update_magazines.py --no-pr        # push, but don't open a PR
    python dev\\scripts\\update_magazines.py --no-push      # commit locally only

Opening the PR uses the GitHub CLI (gh, signed in with "gh auth login").
Without it, the script prints a link to open the PR in the browser.

Any options not listed below are passed on to build_magazines.py
(e.g. --library "D:\\Calibre Library", --all, --ids 458).
"""

import argparse
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
MAG_DIR = 'dev/text/magazines'


def run(*cmd, check=False):
    return subprocess.run(list(cmd), cwd=REPO, text=True, encoding='utf-8',
                          stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=check)


def git(*args, check=True, capture=True):
    r = subprocess.run(['git', *args], cwd=REPO, text=True,
                       stdout=subprocess.PIPE if capture else None,
                       stderr=subprocess.PIPE if capture else None)
    if check and r.returncode != 0:
        sys.exit(f"git {' '.join(args)} failed:\n{(r.stderr or '').strip()}")
    return (r.stdout or '').strip()


def branch_exists(ref):
    return subprocess.run(['git', 'rev-parse', '--verify', '--quiet', ref], cwd=REPO,
                          stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0


def ahead_count(base, head):
    """Number of commits on head that are not on base."""
    out = git('rev-list', '--count', f'{base}..{head}', check=False)
    return int(out) if out.isdigit() else 0


def github_repo():
    """'owner/name' from the origin URL, or None."""
    url = git('remote', 'get-url', 'origin', check=False)
    m = re.search(r'github\.com[:/]+([^/]+/[^/]+?)(?:\.git)?/?$', url)
    return m.group(1) if m else None


def merge_main(base, start, branch):
    """Merge origin/<base> into the current branch. Conflicts in magazine JSON are
    resolved by deleting the file so the build regenerates it. Returns the list of
    paths that were dropped (empty if the merge needed no help)."""
    if not branch_exists(f'origin/{base}'):
        return []
    behind = ahead_count('HEAD', f'origin/{base}')
    if not behind:
        return []
    print(f'Bringing {branch} up to date with origin/{base} ({behind} commit{"s" if behind != 1 else ""} behind)')
    r = run('git', 'merge', '--no-edit', '--quiet', f'origin/{base}')
    if r.returncode == 0:
        return []

    conflicted = [f for f in git('diff', '--name-only', '--diff-filter=U').splitlines() if f]
    other = [f for f in conflicted if not f.startswith(MAG_DIR + '/')]
    if other or not conflicted:
        git('merge', '--abort', check=False)
        if start != branch:
            git('checkout', '--quiet', start)
        detail = '\n  '.join(other) or (r.stderr or r.stdout).strip()
        sys.exit(f'Merging origin/{base} into {branch} hit conflicts outside {MAG_DIR}:\n  {detail}\n'
                 f'Nothing was changed. Resolve this by hand, then run again.')

    for f in conflicted:
        git('rm', '--quiet', '--force', '--ignore-unmatch', '--', f)
    print(f'{len(conflicted)} magazine file{"s" if len(conflicted) != 1 else ""} conflicted with {base}; '
          f'rebuilding from calibre: {", ".join(Path(f).name for f in conflicted)}')
    return conflicted


def open_pr(repo, branch, base, title, body):
    """Create a PR from branch into base, or report the open one."""
    compare = f'https://github.com/{repo}/compare/{base}...{branch}?expand=1' if repo else None
    gh = shutil.which('gh')
    if not gh:
        print('GitHub CLI (gh) not found, so no PR was opened.')
        if compare:
            print(f'Open it here: {compare}')
        return 0

    r = run(gh, 'pr', 'list', '--head', branch, '--base', base, '--state', 'open',
            '--json', 'url', '--limit', '1')
    if r.returncode == 0:
        try:
            prs = json.loads(r.stdout or '[]')
        except ValueError:
            prs = []
        if prs:
            print(f'PR already open: {prs[0]["url"]}')
            return 0

    args = [gh, 'pr', 'create', '--head', branch, '--base', base, '--title', title, '--body', body]
    if repo:
        args += ['--repo', repo]
    r = run(*args)
    if r.returncode == 0:
        print(f'Opened PR: {r.stdout.strip().splitlines()[-1]}')
        return 0
    print(f'Could not open the PR with gh:\n  {(r.stderr or r.stdout).strip()}')
    if compare:
        print(f'Open it here instead: {compare}')
    return 1


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--branch', default='magazine', help='branch to build on (default: magazine)')
    ap.add_argument('--base', default='main', help='branch to keep up with and open the PR into (default: main)')
    ap.add_argument('--issue', help='GitHub issue number to prefix the commit message with')
    ap.add_argument('--no-push', action='store_true', help='commit locally only (no push, no PR)')
    ap.add_argument('--no-pr', action='store_true', help="push, but don't open a PR")
    ap.add_argument('--push', action='store_true', help=argparse.SUPPRESS)  # old option; pushing is now the default
    ap.add_argument('--stay', action='store_true', help='stay on the magazine branch afterwards')
    a, build_args = ap.parse_known_args()

    start = git('rev-parse', '--abbrev-ref', 'HEAD')
    if git('status', '--porcelain', '--untracked-files=no'):
        sys.exit('You have uncommitted changes to tracked files - commit or stash them first.')

    # fetch quietly; carry on if offline
    subprocess.run(['git', 'fetch', '--quiet', 'origin'], cwd=REPO)

    b = a.branch
    if start != b:
        if branch_exists(b):
            git('checkout', '--quiet', b)
        elif branch_exists(f'origin/{b}'):
            git('checkout', '--quiet', '--track', f'origin/{b}')
        else:
            print(f"Creating branch '{b}' from origin/{a.base}")
            git('checkout', '--quiet', '-b', b, f'origin/{a.base}' if branch_exists(f'origin/{a.base}') else 'HEAD')
    if branch_exists(f'origin/{b}'):
        r = run('git', 'merge', '--ff-only', '--quiet', f'origin/{b}')
        if r.returncode:
            # local and remote magazine have diverged: merge rather than lose either side
            r = run('git', 'merge', '--no-edit', '--quiet', f'origin/{b}')
            if r.returncode:
                git('merge', '--abort', check=False)
                if start != b:
                    git('checkout', '--quiet', start)
                sys.exit(f'Your local {b} and origin/{b} have diverged and do not merge cleanly. '
                         f'Sort this out by hand, then run again.')
    dropped = merge_main(a.base, start, b)
    print(f'On branch {b}')

    builder = REPO / 'dev' / 'scripts' / 'build_magazines.py'
    if not builder.exists():
        if dropped:
            git('merge', '--abort', check=False)
        if start != b:
            git('checkout', '--quiet', start)
        sys.exit(f"{builder} is not on branch '{b}' - merge the branch that adds it first.")
    rc = subprocess.run([sys.executable, str(builder), '--quiet', *build_args], cwd=REPO).returncode

    # anything that conflicted but could not be rebuilt: keep main's copy
    missing = [f for f in dropped if not (REPO / f).exists()]
    for f in missing:
        git('checkout', f'origin/{a.base}', '--', f, check=False)
    if missing:
        print(f"Could not rebuild {len(missing)} file(s); kept {a.base}'s copy: "
              f"{', '.join(Path(f).name for f in missing)}")

    git('add', '--all', MAG_DIR)
    staged = [f for f in git('diff', '--cached', '--name-only', '--', MAG_DIR).splitlines() if f]
    merging = branch_exists('MERGE_HEAD')
    title = ''
    if staged or merging:
        jsons = [Path(f).stem for f in staged if f.endswith('.json')]
        title = f"Add/update {len(jsons)} magazine JSON file{'s' if len(jsons) != 1 else ''} from calibre"
        if a.issue:
            title = f'#{a.issue.lstrip("#")} {title}'
        body = ', '.join(sorted(jsons)) if jsons else ''
        if merging:
            body = (f'Merged origin/{a.base}; rebuilt conflicting files.\n\n' + body).strip()
        msg = title + ('\n\n' + body if body else '')
        git('commit', '--quiet', '-m', msg)
        print(f'Committed: {title}')
    else:
        print('Nothing new to commit.')

    pr_rc = 0
    if not a.no_push:
        if not branch_exists(f'origin/{b}') or ahead_count(f'origin/{b}', b):
            git('push', '--quiet', '-u', 'origin', b, capture=False)
            print(f'Pushed {b} to origin')
            subprocess.run(['git', 'fetch', '--quiet', 'origin'], cwd=REPO)
        if not a.no_pr:
            if branch_exists(f'origin/{a.base}') and (
                    not ahead_count(f'origin/{a.base}', f'origin/{b}')
                    or run('git', 'diff', '--quiet', f'origin/{a.base}', f'origin/{b}').returncode == 0):
                # nothing new, or only merge commits that change no files
                print(f'{b} has no changes that are not already on {a.base}; no PR needed.')
            else:
                new = [Path(f).stem for f in git('diff', '--name-only', f'origin/{a.base}...origin/{b}',
                                                 '--', MAG_DIR).splitlines() if f.endswith('.json')]
                pr_title = title or f"Add/update {len(new)} magazine JSON file{'s' if len(new) != 1 else ''} from calibre"
                pr_body = ('Built by dev/scripts/update_magazines.py.\n\n'
                           + (', '.join(sorted(new)) if new else ''))
                if a.issue:
                    pr_body += f'\n\nRefs #{a.issue.lstrip("#")}'
                pr_rc = open_pr(github_repo(), b, a.base, pr_title, pr_body.strip())

    if start != b and not a.stay:
        git('checkout', '--quiet', start)
        print(f'Back on {start}')
    if rc:
        print('The build reported problems (see above); whatever did build was committed.')
    return rc or pr_rc


if __name__ == '__main__':
    sys.exit(main())
