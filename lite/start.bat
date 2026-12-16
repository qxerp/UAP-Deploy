@echo off
setlocal
set "DIR=%~dp0"
if "%QXERP_JWT_SECRET%"=="" (
  set "QXERP_JWT_SECRET=uap-lite-change-me-to-a-32-char-random-secret"
  echo [WARN] QXERP_JWT_SECRET is not set. Please set a 32+ char random secret before production use.
)
set "QXERP_GO_CONFIG=%DIR%config\config.yaml"
set "QXERP_SEED_ARCHIVE=%DIR%seed\qxerp-seed.archive"
echo Starting UAP Lite on http://localhost:8881 ...
"%DIR%uap-server.exe"
