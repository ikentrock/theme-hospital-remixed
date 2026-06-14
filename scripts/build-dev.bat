@echo off
:: Build theme-hospital-remixed using the minimal developer debug preset.
:: Run scripts\configure-dev.bat first if build\ does not exist.
setlocal

set ROOT=%~dp0..

if not exist "%ROOT%\build\minimal-debug" (
  echo Build directory not found. Running configure first...
  call "%ROOT%\scripts\configure-dev.bat"
  if %ERRORLEVEL% neq 0 exit /b %ERRORLEVEL%
)

echo Building theme-hospital-remixed...
cmake --build --preset dev-minimal-debug
if %ERRORLEVEL% neq 0 (
  echo Build failed.
  exit /b %ERRORLEVEL%
)
echo.
echo Build complete. Binary: build\minimal-debug\CorsixTH\CorsixTH.exe
echo Next step: scripts\run-dev.bat

endlocal
