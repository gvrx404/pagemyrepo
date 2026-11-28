@echo off
cd /d "%~dp0"
set /p MSG=Change ka chhota message likho [update]: 
if "%MSG%"=="" set MSG=update
git add .
git commit -m "%MSG%"
git push
echo.
echo Done! 1-2 minute me site update ho jayegi.
pause
