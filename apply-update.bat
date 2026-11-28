@echo off
setlocal
title PageMyRepo - Apply English Update
cd /d "%~dp0"

set GHUSER=gvrx404
set REPO=pagemyrepo
set DESC=Turn any GitHub README into a beautiful landing page in 10 seconds. Free, no login, one HTML file.
set TOPICS=github-pages,landing-page,readme,readme-generator,static-site-generator,website-builder,developer-tools,open-source,html,javascript

echo [1/3] Committing the English README and site...
git add .
git commit -m "Standardize UI and README in English"

echo [2/3] Pushing to GitHub...
git push
if errorlevel 1 (
  echo [ERROR] Push failed. Run this file from inside your pagemyrepo folder.
  pause
  exit /b 1
)

where gh >nul 2>nul
if errorlevel 1 (
  echo.
  echo GitHub CLI not found. Add these manually in the repository About section:
  echo   Description: %DESC%
  echo   Website: https://%GHUSER%.github.io/%REPO%
  echo   Topics: %TOPICS%
  start "" "https://github.com/%GHUSER%/%REPO%"
  pause
  exit /b 0
)

echo [3/3] Setting description, website and topics...
gh repo edit "%GHUSER%/%REPO%" --description "%DESC%" --homepage "https://%GHUSER%.github.io/%REPO%" --add-topic "%TOPICS%"

echo.
echo DONE! Refresh: https://github.com/%GHUSER%/%REPO%
start "" "https://github.com/%GHUSER%/%REPO%"
pause
