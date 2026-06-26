@echo off
setlocal enabledelayedexpansion
title Olympus Packs - Launcher
cd /d "%~dp0"

echo ============================================
echo   OLYMPUS PACKS - starting on your laptop
echo ============================================
echo.

REM --- Check Node is installed ---
where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js is not installed or not on PATH.
  echo Install the LTS version from https://nodejs.org then run this again.
  echo.
  pause
  exit /b 1
)
for /f "delims=" %%v in ('node -v') do echo Using Node %%v
echo.

REM --- Single keys file at project root ---
if not exist ".env" (
  echo Creating .env from .env.example ...
  copy /y ".env.example" ".env" >nul
)

REM --- Install app dependencies (first run only) ---
if not exist "node_modules" (
  echo Installing app dependencies ^(first run, may take a few minutes^)...
  call npm install
  if errorlevel 1 (
    echo [ERROR] npm install failed for the app.
    pause
    exit /b 1
  )
)

REM --- Install server dependencies (first run only) ---
if not exist "server\node_modules" (
  echo Installing server dependencies...
  pushd server
  call npm install
  if errorlevel 1 (
    echo [ERROR] npm install failed for the server.
    popd
    pause
    exit /b 1
  )
  popd
)

echo.
echo --------------------------------------------
echo  REMINDER: put both Stripe keys in ONE file:  .env
echo   - EXPO_PUBLIC_STRIPE_PUBLISHABLE_KEY ^(pk_...^)
echo   - STRIPE_SECRET_KEY ^(your ROTATED sk_...^)
echo  The app UI runs fine without them; only payments need them.
echo --------------------------------------------
echo.

REM --- Launch the Stripe backend in its own window ---
echo Starting Stripe backend in a new window (http://localhost:4242)...
start "Olympus Stripe Backend" cmd /k "cd /d "%~dp0server" && npm start"

REM --- Give the backend a moment, then start Expo here ---
timeout /t 3 /nobreak >nul
echo.
echo Starting the Expo app...
echo   * Press  i  for the iOS simulator (Mac only)
echo   * Or install "Expo Go" on your iPhone and scan the QR code
echo.
call npm start

endlocal
