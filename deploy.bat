@echo off
setlocal
title PageMyRepo - One Click Deploy
cd /d "%~dp0"

echo ==========================================
echo    PageMyRepo - One Click GitHub Deploy
echo ==========================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Git installed nahi hai.
  echo Pehle yahan se install karo: https://git-scm.com/download/win
  echo Install hone ke baad ye file dobara double-click karo.
  start https://git-scm.com/download/win
  pause
  exit /b 1
)

set /p GHUSER=Apna GitHub username daalo: 
if "%GHUSER%"=="" (
  echo Username khaali hai. Dobara chalao.
  pause
  exit /b 1
)
set /p REPO=Repo ka naam [pagemyrepo]: 
if "%REPO%"=="" set REPO=pagemyrepo

echo.
echo [1/5] Files me username daal raha hoon...
powershell -NoProfile -Command "foreach($f in 'index.html','README.md','LICENSE'){ $p=Join-Path $PWD $f; $t=[IO.File]::ReadAllText($p); $t=$t.Replace('YOUR_USERNAME.github.io/pagemyrepo','%GHUSER%.github.io/%REPO%').Replace('YOUR_USERNAME','%GHUSER%'); [IO.File]::WriteAllText($p,$t,(New-Object Text.UTF8Encoding $false)) }"

echo [2/5] Git set up kar raha hoon...
if not exist ".git" git init
git config user.name >nul 2>nul || git config user.name "%GHUSER%"
git config user.email >nul 2>nul || git config user.email "%GHUSER%@users.noreply.github.com"
git branch -M main

echo [3/5] Files add + commit...
git add .
git commit -m "Initial release: PageMyRepo"

where gh >nul 2>nul
if errorlevel 1 goto manual

echo [4/5] GitHub CLI mila. Repo bana ke push kar raha hoon...
gh auth status >nul 2>nul
if errorlevel 1 gh auth login
gh repo create "%GHUSER%/%REPO%" --public --source=. --remote=origin --push
if errorlevel 1 goto manual

echo [5/5] GitHub Pages ON kar raha hoon...
gh api -X POST "repos/%GHUSER%/%REPO%/pages" -f "source[branch]=main" -f "source[path]=/" >nul 2>nul
goto done

:manual
echo.
echo [4/5] Ab browser me ek KHAALI repo banana hai.
echo   Name: %REPO%   ^|   Public   ^|   README / .gitignore / LICENSE tick MAT karna
echo   Browser khul raha hai. Create repository dabao, phir yahan wapas aake koi key dabao.
start "" "https://github.com/new?name=%REPO%&visibility=public"
pause
git remote remove origin >nul 2>nul
git remote add origin https://github.com/%GHUSER%/%REPO%.git
echo.
echo Push ho raha hai. Agar login window aaye to GitHub me sign in kar do.
git push -u origin main
if errorlevel 1 (
  echo.
  echo [ERROR] Push fail hua. Check karo: repo ka naam sahi hai, aur repo khaali hai.
  pause
  exit /b 1
)
echo.
echo [5/5] Last step: Pages ON karna hai. Settings page khul raha hai:
echo   Source = Deploy from a branch ^| Branch = main ^| Folder = / (root) ^| Save
start "" "https://github.com/%GHUSER%/%REPO%/settings/pages"
pause

:done
echo.
echo ==========================================
echo   DONE!  1-2 minute baad live hoga:
echo   https://%GHUSER%.github.io/%REPO%
echo ==========================================
start "" "https://%GHUSER%.github.io/%REPO%"
pause
