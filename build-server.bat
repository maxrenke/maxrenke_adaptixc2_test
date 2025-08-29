@echo off
echo =========================================
echo Building AdaptixC2 Server Container
echo =========================================

echo.
echo This will build the AdaptixC2 server Docker container.
echo This process may take several minutes...
echo.

docker build -f Dockerfile.server -t adaptix-server .

if %ERRORLEVEL% EQU 0 (
    echo.
    echo SUCCESS: Server container built successfully!
    echo.
    echo You can now run: start-adaptix.bat
    echo.
) else (
    echo.
    echo ERROR: Failed to build server container
    echo.
)

pause
