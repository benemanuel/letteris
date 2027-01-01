echo %1 %2 >> statistics.txt
findstr %1 ..\%2.utf8_txt|wc.exe >> statistics.txt
