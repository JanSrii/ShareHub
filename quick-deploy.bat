@echo off
echo ========================================
echo   ShareHub - Quick Deployment
echo ========================================
echo.

REM Open in browser immediately
echo Opening website in browser...
start index.html

REM Initialize git and prepare for GitHub
echo.
echo Initializing Git repository...
git init
git add .
git commit -m "ShareHub: Professional file-sharing platform with Telegram-like features"
git branch -M main

echo.
echo ========================================
echo   READY FOR GITHUB!
echo ========================================
echo.
echo Your ShareHub platform is ready!
echo.
echo NEXT STEPS:
echo 1. Create a new repository on GitHub.com
echo 2. Name it: sharehub-platform
echo 3. Make it PUBLIC for GitHub Pages
echo 4. Copy the repository URL
echo 5. Run: git remote add origin [YOUR-REPO-URL]
echo 6. Run: git push -u origin main
echo 7. Enable GitHub Pages in repository settings
echo.
echo LINKEDIN POST (copy this):
echo ================================
echo.
echo 🚀 Just launched ShareHub - A revolutionary file-sharing platform!
echo.
echo ✨ Features:
echo • Global file sharing with real-time messaging  
echo • Telegram-like chat interface
echo • Secure end-to-end encryption
echo • Cross-platform compatibility
echo • Professional responsive design
echo.
echo 🔗 Live Demo: [Your GitHub Pages URL]
echo 💻 Source: [Your GitHub Repository URL]
echo.
echo Built with HTML5, CSS3 ^& JavaScript
echo #WebDevelopment #FileSharing #JavaScript #OpenSource
echo.
pause