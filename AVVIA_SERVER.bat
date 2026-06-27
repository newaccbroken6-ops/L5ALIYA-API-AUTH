@echo off
title LINUX CHEATS - Auth Server
color 5F
cls
echo.
echo  ========================================
echo    LINUX CHEATS - Auth Server
echo  ========================================
echo.
echo  Avvio server su http://localhost:3000
echo.

cd /d "%~dp0"

:: Controlla se node e' installato
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo  [ERRORE] Node.js non trovato!
    echo  Installa Node.js da: https://nodejs.org
    pause
    exit /b 1
)

:: Controlla se index.js esiste
if not exist "index.js" (
    echo  [ERRORE] index.js non trovato!
    echo  Assicurati di eseguire questo bat dalla cartella apikey-auth-demo
    pause
    exit /b 1
)

:: Installa dipendenze se node_modules non esiste
if not exist "node_modules" (
    echo  Installazione dipendenze...
    call npm install
    echo.
)

echo  Server avviato! Non chiudere questa finestra.
echo  Premi CTRL+C per fermare il server.
echo.
echo  ----------------------------------------
node index.js

echo.
echo  Server fermato.
pause
