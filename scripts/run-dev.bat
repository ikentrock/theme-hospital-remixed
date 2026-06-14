@echo off
:: Run theme-hospital-remixed (minimal debug build).
setlocal

set ROOT=%~dp0..
set BINARY=%ROOT%\build\minimal-debug\CorsixTH\CorsixTH.exe

if not exist "%BINARY%" (
  echo Error: %BINARY% not found. Run scripts\build-dev.bat first.
  exit /b 1
)

echo Launching CorsixTH...
"%BINARY%" %*

endlocal
