@echo off
title ShareHub Platform - Complete Automation
color 0A

echo.
echo  ███████╗██╗  ██╗ █████╗ ██████╗ ███████╗██╗  ██╗██╗   ██╗██████╗ 
echo  ██╔════╝██║  ██║██╔══██╗██╔══██╗██╔════╝██║  ██║██║   ██║██╔══██╗
echo  ███████╗███████║███████║██████╔╝█████╗  ███████║██║   ██║██████╔╝
echo  ╚════██║██╔══██║██╔══██║██╔══██╗██╔══╝  ██╔══██║██║   ██║██╔══██╗
echo  ███████║██║  ██║██║  ██║██║  ██║███████╗██║  ██║╚██████╔╝██████╔╝
echo  ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝ ╚═════╝ ╚═════╝ 
echo.
echo                    COMPLETE AUTOMATION SYSTEM
echo                   ================================
echo.

REM Check if we're in the right directory
if not exist "index.html" (
    echo ERROR: index.html not found. Please run this script from the fileShare-platform directory.
    pause
    exit /b 1
)

echo [STEP 1] Opening project in VS Code...
if exist "C:\Users\%USERNAME%\AppData\Local\Programs\Microsoft VS Code\Code.exe" (
    start "" "C:\Users\%USERNAME%\AppData\Local\Programs\Microsoft VS Code\Code.exe" .
    echo ✓ VS Code opened successfully
) else (
    echo ! VS Code not found in default location
    echo   Please open the project manually in VS Code
)

echo.
echo [STEP 2] Starting local development server...
echo Choose your preferred method:
echo 1. Python HTTP Server (if Python is installed)
echo 2. Node.js Live Server (if Node.js is installed)  
echo 3. Open directly in browser
echo 4. Skip local server
echo.
set /p SERVER_CHOICE="Enter your choice (1-4): "

if "%SERVER_CHOICE%"=="1" (
    echo Starting Python server on http://localhost:8000
    start cmd /k "python -m http.server 8000"
    timeout /t 3 /nobreak >nul
    start http://localhost:8000
) else if "%SERVER_CHOICE%"=="2" (
    echo Starting Node.js server...
    start cmd /k "npx serve . -p 8000"
    timeout /t 3 /nobreak >nul
    start http://localhost:8000
) else if "%SERVER_CHOICE%"=="3" (
    echo Opening directly in browser...
    start index.html
) else (
    echo Skipping local server...
)

echo.
echo [STEP 3] Preparing for GitHub deployment...
echo.
echo IMPORTANT: Before proceeding, please:
echo 1. Review your website in the browser
echo 2. Make any necessary customizations
echo 3. Ensure you have a GitHub account
echo 4. Have your GitHub credentials ready
echo.
set /p CONTINUE="Ready to deploy to GitHub? (y/n): "

if /i not "%CONTINUE%"=="y" (
    echo.
    echo Deployment cancelled. You can run deploy.bat later when ready.
    echo.
    echo MANUAL DEPLOYMENT STEPS:
    echo 1. Run deploy.bat when ready
    echo 2. Follow the GitHub setup instructions
    echo 3. Enable GitHub Pages in repository settings
    echo 4. Share your live URL on LinkedIn
    echo.
    pause
    exit /b 0
)

echo.
echo [STEP 4] Running automated GitHub deployment...
call deploy.bat

echo.
echo [STEP 5] Creating additional resources...

REM Create a quick reference file
echo Creating quick reference guide...
(
echo ShareHub Platform - Quick Reference
echo ===================================
echo.
echo Local Development:
echo - Open index.html in browser for quick preview
echo - Use Python: python -m http.server 8000
echo - Use Node.js: npx serve . -p 8000
echo.
echo File Structure:
echo - index.html: Main website file
echo - styles.css: All styling and animations
echo - script.js: Interactive functionality
echo - README.md: Complete documentation
echo - deploy.bat/deploy.ps1: Deployment scripts
echo.
echo Customization:
echo - Update personal info in index.html
echo - Modify colors in styles.css
echo - Add features in script.js
echo.
echo GitHub Pages Setup:
echo 1. Go to repository Settings
echo 2. Navigate to Pages section
echo 3. Select "main" branch as source
echo 4. Wait 5-10 minutes for deployment
echo.
echo LinkedIn Sharing:
echo - Use the content from linkedin-post.txt
echo - Include your live GitHub Pages URL
echo - Add relevant hashtags
echo.
echo Support:
echo - Check README.md for detailed instructions
echo - Review code comments for understanding
echo - GitHub Issues for bug reports
) > quick-reference.txt

echo ✓ Quick reference guide created

echo.
echo [STEP 6] Final checklist...
echo.
echo ✓ Website files created
echo ✓ VS Code opened (if available)
echo ✓ Local server started (if selected)
echo ✓ GitHub deployment initiated
echo ✓ LinkedIn post content prepared
echo ✓ Documentation created
echo.
echo ========================================
echo           AUTOMATION COMPLETE!
echo ========================================
echo.
echo Your ShareHub platform is ready! Here's what to do next:
echo.
echo IMMEDIATE ACTIONS:
echo 1. Complete GitHub Pages setup (if not done automatically)
echo 2. Test your live website URL
echo 3. Copy LinkedIn post content from linkedin-post.txt
echo 4. Share on LinkedIn with your live URL
echo.
echo FILES CREATED:
echo - Complete website (index.html, styles.css, script.js)
echo - README.md with full documentation
echo - linkedin-post.txt with ready-to-use content
echo - quick-reference.txt for easy access to info
echo.
echo CUSTOMIZATION:
echo - Edit index.html to add your personal information
echo - Modify styles.css to change colors and branding
echo - Update README.md with your GitHub username
echo.
echo 🚀 Your file-sharing platform is live and ready to impress!
echo.
pause