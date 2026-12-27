@echo off
cd /d "%~dp0"

rem GitHub rejects files over 100 MB
set TOOBIG=
for /f "delims=" %%F in ('dir /s /b /a-d mods config resourcepacks shaderpacks 2^>nul') do if %%~zF GTR 104857600 (
    echo Over 100 MB: %%F
    set TOOBIG=1
)
if defined TOOBIG (
    echo Shrink the file, or move it out of this folder and upload it
    echo to the "big-mods" release of this repository on GitHub.
    goto error
)

git add -A
git commit --allow-empty -m "Modpack update"
if errorlevel 1 goto error
git pull --rebase
if errorlevel 1 goto error
git push
if errorlevel 1 goto error
echo.
echo Done. GitHub will rebuild manifest.json in about a minute.
pause
exit /b 0

:error
echo.
echo FAILED. Nothing was published, see the message above.
pause
exit /b 1
