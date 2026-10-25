@echo off
setlocal
cd /d "%~dp0"

set "LOCAL_FLUTTER=%~dp0..\flutter-sdk-stable\bin\flutter.bat"

if exist "%LOCAL_FLUTTER%" (
  call "%LOCAL_FLUTTER%" pub get
  if errorlevel 1 goto error
  call "%LOCAL_FLUTTER%" run -d chrome
  goto end
)

where flutter >nul 2>nul
if errorlevel 1 (
  echo Flutter could not be found.
  echo Install Flutter or add its bin folder to your PATH, then try again.
  pause
  exit /b 1
)

call flutter pub get
if errorlevel 1 goto error
call flutter run -d chrome
goto end

:error
echo.
echo DevFolio could not start. Read the error above for details.
pause
exit /b 1

:end
endlocal
