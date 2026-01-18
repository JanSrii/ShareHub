@echo off
echo ========================================
echo   ShareHub Platform Auto-Deployment
echo ========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git is not installed or not in PATH
    echo Please install Git from https://git-scm.com/
    pause
    exit /b 1
)

echo [1/6] Initializing Git repository...
git init
if errorlevel 1 (
    echo ERROR: Failed to initialize Git repository
    pause
    exit /b 1
)

echo [2/6] Adding all files to Git...
git add .
if errorlevel 1 (
    echo ERROR: Failed to add files to Git
    pause
    exit /b 1
)

echo [3/6] Creating initial commit...
git commit -m "Initial commit: ShareHub file-sharing platform with Telegram-like features"
if errorlevel 1 (
    echo ERROR: Failed to create commit
    pause
    exit /b 1
)

echo [4/6] Setting up main branch...
git branch -M main
if errorlevel 1 (
    echo ERROR: Failed to set main branch
    pause
    exit /b 1
)

echo.
echo ========================================
echo   MANUAL STEPS REQUIRED
echo ========================================
echo.
echo 1. Go to GitHub.com and create a new repository
echo 2. Name it: sharehub-platform (or your preferred name)
echo 3. Make it PUBLIC (required for GitHub Pages)
echo 4. DO NOT initialize with README, .gitignore, or license
echo 5. Copy the repository URL (https://github.com/yourusername/reponame.git)
echo.
set /p REPO_URL="Enter your GitHub repository URL: "

if "%REPO_URL%"=="" (
    echo ERROR: Repository URL cannot be empty
    pause
    exit /b 1
)

echo [5/6] Adding remote origin...
git remote add origin %REPO_URL%
if errorlevel 1 (
    echo ERROR: Failed to add remote origin
    pause
    exit /b 1
)

echo [6/6] Pushing to GitHub...
git push -u origin main
if errorlevel 1 (
    echo ERROR: Failed to push to GitHub
    echo Make sure you have proper authentication set up
    pause
    exit /b 1
)

echo.
echo ========================================
echo   DEPLOYMENT SUCCESSFUL! 
echo ========================================
echo.
echo Your website has been pushed to GitHub!
echo.
echo NEXT STEPS:
echo 1. Go to your GitHub repository
echo 2. Click on "Settings" tab
echo 3. Scroll down to "Pages" section
echo 4. Under "Source", select "Deploy from a branch"
echo 5. Select "main" branch and "/ (root)" folder
echo 6. Click "Save"
echo 7. Wait 5-10 minutes for deployment
echo 8. Your site will be available at:
echo    https://yourusername.github.io/repository-name
echo.
echo LINKEDIN POST CONTENT:
echo ========================
echo.
echo 🚀 Just launched ShareHub - A revolutionary file-sharing platform!
echo.
echo ✨ Features:
echo • Global file sharing with real-time messaging
echo • Telegram-like chat interface
echo • Secure end-to-end encryption
echo • Cross-platform compatibility
echo • Unlimited storage and no file size limits
echo.
echo 🔗 Check it out: [Your GitHub Pages URL]
echo 💻 Source code: %REPO_URL%
echo.
echo Built with HTML5, CSS3, and JavaScript
echo #WebDevelopment #FileSharing #JavaScript #OpenSource
echo.
pause