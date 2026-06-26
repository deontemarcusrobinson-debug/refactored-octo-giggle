@echo off
setlocal
title Olympus Packs - DEBUG
cd /d "%~dp0"

echo ============================================
echo   OLYMPUS PACKS - debug / capture errors
echo ============================================
echo.
echo Writing diagnostics to expo-log.txt . This window stays open.
echo.

> expo-log.txt echo --- Node / npm versions ---
node -v >> expo-log.txt 2>&1
npm -v >> expo-log.txt 2>&1

>> expo-log.txt echo.
>> expo-log.txt echo --- expo-doctor ---
echo Running expo-doctor (checks for dependency problems)...
call npx --yes expo-doctor >> expo-log.txt 2>&1

>> expo-log.txt echo.
>> expo-log.txt echo --- expo start ---
echo.
echo Starting Expo. If a QR code appears, it works - press w for web.
echo If the window would normally close, it WON'T now - the error stays on screen.
echo (Expo output is also saved to expo-log.txt)
echo.

call npx expo start

echo.
echo ============================================
echo  Expo stopped. Full log saved to:
echo    %~dp0expo-log.txt
echo  If it crashed, send me the contents of that file.
echo ============================================
echo.
pause
endlocal
