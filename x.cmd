@echo off
setlocal
cd /d "%~dp0" || exit /b 1

if not defined RQBIT_OUTPUT_FOLDER set "RQBIT_OUTPUT_FOLDER=%USERPROFILE%\Downloads"
node --version >nul 2>&1 || set "MISE_NODE_VERSION=24.22.3"

cargo run --release --locked -p rqbit -- server start "%RQBIT_OUTPUT_FOLDER%" %*
exit /b %errorlevel%
