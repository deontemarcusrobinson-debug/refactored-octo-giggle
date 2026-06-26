@echo off
setlocal
title Olympus Packs - Browser Preview
cd /d "%~dp0"

echo ============================================
echo   OLYMPUS PACKS - opening browser preview
echo ============================================
echo.

REM --- Check Node (only needed for the Stripe backend) ---
where node >nul 2>nul
if errorlevel 1 (
  echo [WARN] Node.js not found. The preview will still open, but the
  echo        Stripe payment popups need Node. Install LTS from https://nodejs.org
  echo.
  goto OPEN
)

REM --- Single keys file at project root ---
if not exist ".env" (
  echo Creating .env from .env.example ...
  copy /y ".env.example" ".env" >nul
)

REM --- Install backend dependencies (first run only) ---
if not exist "server\node_modules" (
  echo Installing backend dependencies ^(first run, may take a minute^)...
  pushd server
  call npm install
  popd
)

REM --- Start the Stripe backend in its own window (skip if already running) ---
echo Starting Stripe backend (http://localhost:4242)...
start "Olympus Stripe Backend" cmd /k "cd /d "%~dp0server" && npm start"
timeout /t 2 /nobreak >nul

:OPEN
echo Opening preview.html in your default browser...
start "" "%~dp0preview.html"

echo.
echo Done. The app is open in your browser.
echo - Use TEST Stripe keys in .env to try payments (card 4242 4242 4242 4242).
echo - Close the "Olympus Stripe Backend" window to stop the server.
echo.
timeout /t 4 /nobreak >nul
endlocal
