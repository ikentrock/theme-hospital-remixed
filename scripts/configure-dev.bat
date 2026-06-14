@echo off
:: Configure theme-hospital-remixed using the minimal developer debug preset.
:: Requires: cmake, ninja, and core dependencies (see docs/build-windows.md).
setlocal

set ROOT=%~dp0..
echo Configuring theme-hospital-remixed (dev-minimal-debug)...
cmake --preset dev-minimal-debug -S "%ROOT%"
if %ERRORLEVEL% neq 0 (
  echo Configuration failed.
  exit /b %ERRORLEVEL%
)
echo.
echo Configuration complete. Build directory: build\minimal-debug\
echo Next step: scripts\build-dev.bat

endlocal
