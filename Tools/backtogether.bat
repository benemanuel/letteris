@echo off
setlocal
cd /d "%~dp0"
set "SRC=..\..\cantillation-sequences"
set "MISSING="

echo backtogether - move new book files from cantillation-sequences
rem the database calls the book Songofsongs, here it is Sos
if exist "%SRC%\Songofsongs.utf8_txt" move /Y "%SRC%\Songofsongs.utf8_txt" "%SRC%\Sos.utf8_txt" > NUL
if exist ..\Songofsongs.utf8_txt move /Y ..\Songofsongs.utf8_txt ..\Sos.utf8_txt > NUL
for /F "tokens=1,2" %%a in (..\booksnames.txt) do if exist "%SRC%\%%b.utf8_txt" (
  echo   %%b
  move /Y "%SRC%\%%b.utf8_txt" "..\%%b.utf8_txt" > NUL
  rem createbooktex.bat rebuilds the html only of files with the archive flag
  attrib +a "..\%%b.utf8_txt"
)

rem never build letteris.utf8_txt without all the books
for /F "tokens=1,2" %%a in (..\booksnames.txt) do if not exist "..\%%b.utf8_txt" (
  echo MISSING: %%b.utf8_txt
  set MISSING=1
)
if defined MISSING (
  echo Stopped - letteris.utf8_txt was not changed.
  exit /b 1
)

rem today's date, e.g. 01-Jan-2027, for letteris.utf8_txt and docs\index.html
for /F %%d in ('powershell -NoProfile -Command "(Get-Date).ToString('dd-MMM-yyyy',[cultureinfo]::InvariantCulture)"') do set "TODAY=%%d"
echo "Edited updated  %TODAY% " > ..\tmp.tmp

echo backtogether - to take all parts together again
copy ..\header.txt + ..\tmp.tmp ..\letteris.utf8_txt  >  NUL
for /F "tokens=1,2" %%a in (..\booksnames.txt) do type ..\%%b.utf8_txt >> ..\letteris.utf8_txt
call "%~dp0updatehtml.bat"
rem del %date%.tmp /q
rem del ..\%date%.tmp /q
