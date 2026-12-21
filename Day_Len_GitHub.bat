@echo off
chcp 65001 >nul
echo ============================================================
echo   DAY TOAN BO GAME + MP3 MIEN NAM LEN GITHUB (1 CLICK)
echo ============================================================
git --version >nul 2>&1
if errorlevel 1 (
    echo [LOI] May tinh chua cai Git! Tai nhanh tai: https://git-scm.com/download/win
    echo Hoac dung phan mem GitHub Desktop: https://desktop.github.com/
    pause
    exit /b 1
)

echo.
set "REPO_URL="
set /p "REPO_URL=Dan link repo GitHub cua ban (vd: https://github.com/ten/rua-bien.git): "
if "%REPO_URL%"=="" (
    echo Ban chua nhap link repo!
    pause
    exit /b 1
)

if not exist ".git" (
    git init
    git branch -M main
    git remote add origin "%REPO_URL%"
) else (
    git remote set-url origin "%REPO_URL%"
)

echo.
echo [1/3] Dang them toan bo file (index.html, audio, img, .github)...
git add -A

echo [2/3] Dang dong goi commit...
git commit -m "Deploy game Rua Bien voi giong AI Mien Nam tinh"

echo [3/3] Dang day len GitHub (se hoi dang nhap GitHub lan dau neu chua dang nhap)...
git push -u origin main --force

echo.
echo ============================================================
echo   HOAN TAT!
echo   Bay gio vao GitHub -> Settings -> Pages -> Source: GitHub Actions
echo   Roi vao tab Actions -> Deploy to GitHub Pages -> Run workflow!
echo ============================================================
pause
