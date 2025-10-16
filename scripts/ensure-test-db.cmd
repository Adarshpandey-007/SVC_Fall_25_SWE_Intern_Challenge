@echo off
setlocal ENABLEDELAYEDEXPANSION

REM Ensure Docker is available
where docker >nul 2>&1
if errorlevel 1 (
  echo [ensure-test-db] Docker is not installed or not in PATH.
  echo Please install Docker Desktop and try again.
  exit /b 1
)

REM Check if container exists
for /f "tokens=*" %%i in ('docker ps -a --filter "name=fairdatause-test-db" --format "{{.Names}}"') do set CONTAINER=%%i

if "%CONTAINER%"=="" (
  echo [ensure-test-db] Creating and starting Postgres test container...
  docker run --name fairdatause-test-db -e POSTGRES_DB=fairdatause_test -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres:15
) else (
  echo [ensure-test-db] Starting existing Postgres test container...
  docker start fairdatause-test-db >nul 2>&1
)

echo [ensure-test-db] Waiting for Postgres to be ready...
set RETRIES=30
set COUNT=0
:wait_loop
set /a COUNT+=1
docker exec fairdatause-test-db pg_isready -U postgres >nul 2>&1
if errorlevel 1 (
  if %COUNT% GEQ %RETRIES% (
    echo [ensure-test-db] Postgres did not become ready in time.
    exit /b 1
  )
  timeout /t 2 >nul
  goto wait_loop
)

echo [ensure-test-db] Postgres is ready.
set TEST_DATABASE_URL=postgresql://postgres:postgres@localhost:5432/fairdatause_test
echo [ensure-test-db] TEST_DATABASE_URL set to %TEST_DATABASE_URL%

exit /b 0
