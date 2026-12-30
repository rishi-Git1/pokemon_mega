@echo off
setlocal
set "dest=%USERPROFILE%\Documents\GitHub\pokemon_mega"
if not exist "%dest%\.git" goto failed
if not exist "%~dp0index.html" goto failed
if not exist "%dest%\index.html" goto install
fc /b "%~dp0index.html" "%dest%\index.html" >nul && goto launch
powershell.exe -NoProfile -Command "if ((Get-FileHash -LiteralPath (Join-Path $env:dest 'index.html')).Hash -ne '577D01AC316EEE93A4A1B150F7D8432E520F7BD308561DDE64ED1D448713A97F') {exit 1}" || goto conflict
if exist "%dest%\index.previous.html" goto conflict
copy /-Y "%dest%\index.html" "%dest%\index.previous.html" || goto failed
:install
copy /Y "%~dp0index.html" "%dest%\index.html" || goto failed
:launch
start "" "%dest%\index.html"
exit /b 0
:conflict
echo Found local changes or a previous backup. No files changed.
pause
exit /b 1
:failed
echo Check that the repository and the new index.html are present.
pause
exit /b 1
