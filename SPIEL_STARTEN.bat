@echo off
rem ===========================================================================
rem  THE WORLD IS LYING - Version 0.3 "The World Gets Crazier"
rem  Startet das fertig gebaute Spiel (dist\index.html) im Standardbrowser.
rem  Es wird kein Server, kein Internet und kein Node.js benoetigt.
rem ===========================================================================
cd /d "%~dp0"

if not exist "dist\index.html" (
  echo.
  echo  Die Spieldatei "dist\index.html" wurde nicht gefunden.
  echo.
  echo  So wird sie erstellt ^(einmalig, nur fuer Entwickler^):
  echo    1. Node.js installieren ^(https://nodejs.org^)
  echo    2. In diesem Ordner ausfuehren:  npm install
  echo    3. Danach ausfuehren:             npm run build
  echo.
  echo  Alternativ direkt im Quellordner starten:  npm run dev
  echo.
  pause
  exit /b 1
)

start "" "%~dp0dist\index.html"
exit /b 0
