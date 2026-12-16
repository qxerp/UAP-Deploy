@echo off
setlocal
set "APP_DIR=%~dp0.."
for %%I in ("%APP_DIR%") do set "APP_DIR=%%~fI"

sc query UAPServer >nul 2>&1
if %errorlevel%==0 (
  sc stop UAPServer >nul 2>&1
  timeout /t 2 /nobreak >nul
  sc delete UAPServer >nul 2>&1
  timeout /t 1 /nobreak >nul
)

sc create UAPServer binPath= "\"%APP_DIR%\uap-server.exe\" --config \"%APP_DIR%\config\config.yaml\" --service" start= auto DisplayName= "UAP Community Server"
sc description UAPServer "UAP No-Code Platform Community Edition Server"
sc start UAPServer
endlocal
