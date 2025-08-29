@echo off
echo =========================================
echo Stopping AdaptixC2 Server
echo =========================================

docker stop adaptix-server
docker rm adaptix-server

echo.
echo AdaptixC2 Server has been stopped and removed.
echo.
pause
