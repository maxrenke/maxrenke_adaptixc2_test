@echo off
echo =========================================
echo AdaptixC2 Docker Setup Manager
echo =========================================

echo.
echo Checking Docker status...
docker --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Docker is not installed or not in PATH
    pause
    exit /b 1
)

echo Docker is available.
echo.

echo Starting AdaptixC2 Server...
docker rm -f adaptix-server >nul 2>&1
docker run -d --name adaptix-server ^
    -p 4321:4321 ^
    -p 8080:8080 ^
    -p 4444:4444 ^
    -v "%~dp0data\server:/app/data" ^
    -v "%~dp0logs\server:/app/logs" ^
    adaptix-server

if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Failed to start server container
    echo Make sure you've built the server first: docker build -f Dockerfile.server -t adaptix-server .
    pause
    exit /b 1
)

echo.
echo Waiting for server to start...
timeout /t 5 /nobreak >nul

echo.
echo Checking server status...
docker logs adaptix-server | findstr "Starting server"
if %ERRORLEVEL% EQU 0 (
    echo SUCCESS: AdaptixC2 Server is running!
    echo.
    echo Server Access Information:
    echo - Teamserver URL: https://localhost:4321/endpoint
    echo - HTTP Listener: http://localhost:8080
    echo - TCP Listener: tcp://localhost:4444
    echo - Default Password: pass
    echo.
    echo You can now connect using:
    echo 1. The AdaptixClient GUI (if built locally)
    echo 2. Direct API calls to the teamserver
    echo.
    echo To stop the server: stop-adaptix.bat
    echo To view logs: docker logs adaptix-server -f
    echo.
) else (
    echo WARNING: Server may not have started properly
    echo Check logs: docker logs adaptix-server
)

pause
