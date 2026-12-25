@echo off
title Groot Nexa Android Setup
echo =====================================
echo       GROOT NEXA ANDROID SETUP
echo =====================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js nahi mila. Pehle Node.js LTS install karein.
  pause
  exit /b 1
)
echo [1/3] Installing project packages...
call npm install
if errorlevel 1 goto fail
if not exist android (
  echo [2/3] Adding Android platform...
  call npx cap add android
  if errorlevel 1 goto fail
) else (
  echo Android platform pehle se maujood hai.
)
echo [3/3] Syncing and opening Android Studio...
call npx cap sync android
if errorlevel 1 goto fail
call npx cap open android
if errorlevel 1 goto fail
echo Done.
pause
exit /b 0
:fail
echo Setup mein error aaya. Upar diya error check karein.
pause
exit /b 1
