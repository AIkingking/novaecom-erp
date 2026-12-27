@echo off
chcp 65001 >nul
setlocal EnableExtensions
cd /d "%~dp0"

echo ============================================================
echo   NovaEcom ERP (星航跨境ERP) - Local Quick Start
echo ============================================================

if not defined JAVA_HOME (
  for /d %%J in ("%~dp0.tools\jdk-*" "%~dp0..\.tools\jdk-*") do set "JAVA_HOME=%%~J"
)
if not defined JAVA_HOME (
  echo [ERROR] JDK 17 not found.
  echo         Set JAVA_HOME, or put a portable JDK under .tools\jdk-*
  exit /b 1
)
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo [1/3] Starting backend with H2 in-memory DB + demo data ...
start "NovaEcom Backend" cmd /k "gradlew.bat bootTestRun --no-daemon"

pushd lemon-web
echo [2/3] Checking frontend dependencies ...
if not exist node_modules (
  call npm install --no-audit --no-fund
  if errorlevel 1 (
    echo [ERROR] npm install failed.
    popd
    exit /b 1
  )
)
echo [3/3] Starting frontend at http://localhost:5173 ...
start "NovaEcom Frontend" cmd /k "npm run dev"
popd

timeout /t 4 >nul
start "" "http://localhost:5173"

echo.
echo Ready! Wait 1-2 minutes for demo data generation.
echo Login: admin / admin123   (SaaS tenant: 星航科技)
echo Close the "NovaEcom Backend" and "NovaEcom Frontend" windows to stop.
endlocal
