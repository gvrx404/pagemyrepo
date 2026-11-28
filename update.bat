@echo off
cd /d "%~dp0"
set /p MSG=Short description of your change [update]: 
if "%MSG%"=="" set MSG=update
git add .
git commit -m "%MSG%"
git push
echo.
echo Done! Your site will update in 1-2 minutes.
pause
