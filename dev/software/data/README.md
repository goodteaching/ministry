# Database scripts

Scripts that rebuild the goodteaching.org database (`goodteaching_org_min`) from this
repository. Generated from the production dump of 5 Nov 2026 and checked against it:
the schema matches production exactly, and every master table matches production row for
row apart from the additions noted below.

## The three kinds of table

| Kind | Tables | Maintained by |
|---|---|---|
| Master data | `mse_author`, `mse_volume`, `mse_bible_book`, `mse_bible_version`, `mse_release_history`, `member_type`, `authors`, `hymn`, `hymn_de`, `hymn_it`, `hymn_nl`, `hymn_line`, `hymn_line_de`, `hymn_line_it`, `hymn_line_nl`, `hymn_meter`, `hymn_categories`, `hymn_schemes`, `hymn_scheme_categories`, `hymn_tune`, `hymn_sing` | the scripts in `master/` |
| Built | `mse_article`, `mse_text`, `mse_bible_ref`, `mse_bible_footnote`, `mse_bible_footnote_ref`, `mse_bible_footnote_xref` | MseBuilder, from the text files |
| Site | `member` | the website; schema only, never scripted or committed |

## Files

| File | What it does | Production? |
|---|---|---|
| `schema/structure.sql` | every table, `CREATE TABLE IF NOT EXISTS`, keys inline, no `DROP` | yes |
| `master/<table>.sql` | makes that table exactly match the script | yes |
| `master/_all.sql` | runs every master script (mysql client `SOURCE`) | yes |
| `local/builder_tables.sql` | the five tables only MseBuilder uses, and `mse_text.localrow` | **no** |
| `local/localfile.sql` | sets `mse_volume.localfile` so MseBuilder can find each `.txt` | **no** |
| `local/grc.sql` | G. R. Cowell's author row and 88 volumes, for local reading only | **no** |

## How the master scripts load

Each script loads its rows into `<table>_new`, then swaps it in with one `RENAME TABLE`
and drops the old copy. The tables are MyISAM (no transactions), so this is what keeps a
failure safe: if any INSERT fails, the live table is untouched and the site never sees an
empty or half-loaded table. Every script ends with a row count to check.

## Order

New database: `schema/structure.sql`, then every `master/` script.
Local MseBuilder database, additionally: `local/builder_tables.sql`, optionally
`local/grc.sql`, then `local/localfile.sql`.
After reloading `master/mse_volume.sql` locally, run `local/grc.sql` (if used) and
`local/localfile.sql` again.

## Additions to production

- `mse_author`: GVW and JDG added; JGB short name corrected to "J. G. Bellett".
- `mse_volume`: GVW 1-8 and JDG 1-2 added.
- GRC is deliberately absent from production and from `master/`.

## Schema differences to know about

- MseBuilder writes `mse_text.localrow`, which production does not have. Local databases
  get it from `local/builder_tables.sql`; anything uploading `mse_text` to production must
  leave that column out (or production needs the column added).
- Production's `mse_text` has the same full-text index twice (`text` and `text_2`);
  `structure.sql` reproduces it as is.

## Superseded

`goodteaching/data/structure.sql`, `goodteaching/data/data.*.sql`, `goodteaching2/data/`
and `MseBuilder/Data/create_tables.sql` are superseded by these scripts. The old
`data.ministry.sql` and `data.hymn.sql` had drifted from production (missing volumes for
AJG, CHM, JGB, JR and SMC; 65 hymn meters; Italian hymns; hymn singing; a different hymn 127).
