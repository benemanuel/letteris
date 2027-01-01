@echo off
setlocal
cd /d "%~dp0"

rem new book files, today's date, letteris.utf8_txt and the html
call "%~dp0backtogether.bat"
if errorlevel 1 (
  echo Rebuild stopped.
  exit /b 1
)
type ..\tmp.tmp | clip

rem today's date in the "until update" line of README.md
powershell -NoProfile -Command "$f=(Resolve-Path '..\README.md').Path; $d=(Get-Date).ToString('dd-MMM-yyyy',[cultureinfo]::InvariantCulture); $t=[IO.File]::ReadAllText($f); [IO.File]::WriteAllText($f,($t -replace 'until update \S+',('until update '+$d)))"

echo statistics
del statistics.txt /q
for /F "tokens=1,2" %%a in (..\booksnames.txt) do call "%~dp0statistics.bat" %%a %%b

findstr Version ..\metadata.txt
notepad ..\metadata.txt
pause

rem create zip versions
7z a ..\letteris.zip ..\letteris.utf8_txt
call "%~dp0createallbooks.bat"
@echo off

del ..\*.tmp /q
echo to update html on server update GitHUB and follow instructions
echo /var/www/hatanach/verse/setup/create/howto.txt
