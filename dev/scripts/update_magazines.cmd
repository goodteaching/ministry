@echo off
rem Build any missing AWIIS / NOM magazine JSON on the "magazine" branch, commit, push and open a PR into main.
rem Options are passed through, e.g.  update_magazines --changed   or   update_magazines --no-pr
python "%~dp0update_magazines.py" %* & exit /b %errorlevel%
