@echo off
setlocal
sc query UAPServer >nul 2>&1
if %errorlevel%==0 (
  sc stop UAPServer >nul 2>&1
  timeout /t 3 /nobreak >nul
  sc delete UAPServer >nul 2>&1
)
endlocal
