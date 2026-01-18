# ShareHub Platform Auto-Deployment Script
# PowerShell version for better error handling and cross-platform support

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   ShareHub Platform Auto-Deployment" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command($cmdname) {
    return [bool](Get-Command -Name $cmdname -ErrorAction SilentlyContinue)
}

# Check if git is installed
if (-not (Test-Command "git")) {
    Write-Host "ERROR: Git is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Git from https://git-scm.com/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

try {
    Write-Host "[1/6] Initializing Git repository..." -ForegroundColor Green
    git init
    if ($LASTEXITCODE -ne 0) { throw "Failed to initialize Git repository" }

    Write-Host "[2/6] Adding all files to Git..." -ForegroundColor Green
    git add .
    if ($LASTEXITCODE -ne 0) { throw "Failed to add files to Git" }

    Write-Host "[3/6] Creating initial commit..." -ForegroundColor Green
    git commit -m "Initial commit: ShareHub file-sharing platform with Telegram-like features"
    if ($LASTEXITCODE -ne 0) { throw "Failed to create commit" }

    Write-Host "[4/6] Setting up main branch..." -ForegroundColor Green
    git branch -M main
    if ($LASTEXITCODE -ne 0) { throw "Failed to set main branch" }

    Write-Host ""
    Write-Host "========================================" -ForegroundColor Yellow
    Write-Host "   MANUAL STEPS REQUIRED" -ForegroundColor Yellow
    Write-Host "========================================" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Go to GitHub.com and create a new repository" -ForegroundColor White
    Write-Host "2. Name it: sharehub-platform (or your preferred name)" -ForegroundColor White
    Write-Host "3. Make it PUBLIC (required for GitHub Pages)" -ForegroundColor White
    Write-Host "4. DO NOT initialize with README, .gitignore, or license" -ForegroundColor White
    Write-Host "5. Copy the repository URL (https://github.com/yourusername/reponame.git)" -ForegroundColor White
    Write-Host ""
    
    $repoUrl = Read-Host "Enter your GitHub repository URL"
    
    if ([string]::IsNullOrWhiteSpace($repoUrl)) {
        throw "Repository URL cannot be empty"
    }

    Write-Host "[5/6] Adding remote origin..." -ForegroundColor Green
    git remote add origin $repoUrl
    if ($LASTEXITCODE -ne 0) { throw "Failed to add remote origin" }

    Write-Host "[6/6] Pushing to GitHub..." -ForegroundColor Green
    git push -u origin main
    if ($LASTEXITCODE -ne 0) { 
        Write-Host "ERROR: Failed to push to GitHub" -ForegroundColor Red
        Write-Host "Make sure you have proper authentication set up" -ForegroundColor Yellow
        throw "Push failed"
    }

    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "   DEPLOYMENT SUCCESSFUL! " -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your website has been pushed to GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "NEXT STEPS:" -ForegroundColor Yellow
    Write-Host "1. Go to your GitHub repository" -ForegroundColor White
    Write-Host "2. Click on 'Settings' tab" -ForegroundColor White
    Write-Host "3. Scroll down to 'Pages' section" -ForegroundColor White
    Write-Host "4. Under 'Source', select 'Deploy from a branch'" -ForegroundColor White
    Write-Host "5. Select 'main' branch and '/ (root)' folder" -ForegroundColor White
    Write-Host "6. Click 'Save'" -ForegroundColor White
    Write-Host "7. Wait 5-10 minutes for deployment" -ForegroundColor White
    Write-Host "8. Your site will be available at:" -ForegroundColor White
    
    # Extract username and repo name from URL
    if ($repoUrl -match "github\.com[:/]([^/]+)/([^/]+)(?:\.git)?") {
        $username = $matches[1]
        $repoName = $matches[2] -replace "\.git$", ""
        $githubPagesUrl = "https://$username.github.io/$repoName"
        Write-Host "   $githubPagesUrl" -ForegroundColor Cyan
    }
    
    Write-Host ""
    Write-Host "LINKEDIN POST CONTENT:" -ForegroundColor Yellow
    Write-Host "========================" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "🚀 Just launched ShareHub - A revolutionary file-sharing platform!" -ForegroundColor White
    Write-Host ""
    Write-Host "✨ Features:" -ForegroundColor White
    Write-Host "• Global file sharing with real-time messaging" -ForegroundColor White
    Write-Host "• Telegram-like chat interface" -ForegroundColor White
    Write-Host "• Secure end-to-end encryption" -ForegroundColor White
    Write-Host "• Cross-platform compatibility" -ForegroundColor White
    Write-Host "• Unlimited storage and no file size limits" -ForegroundColor White
    Write-Host ""
    if ($githubPagesUrl) {
        Write-Host "🔗 Check it out: $githubPagesUrl" -ForegroundColor Cyan
    } else {
        Write-Host "🔗 Check it out: [Your GitHub Pages URL]" -ForegroundColor White
    }
    Write-Host "💻 Source code: $repoUrl" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Built with HTML5, CSS3, and JavaScript" -ForegroundColor White
    Write-Host "#WebDevelopment #FileSharing #JavaScript #OpenSource" -ForegroundColor Magenta
    Write-Host ""

    # Create a LinkedIn post file
    $linkedinPost = @"
🚀 Just launched ShareHub - A revolutionary file-sharing platform!

✨ Features:
• Global file sharing with real-time messaging
• Telegram-like chat interface
• Secure end-to-end encryption
• Cross-platform compatibility
• Unlimited storage and no file size limits

🔗 Check it out: $(if ($githubPagesUrl) { $githubPagesUrl } else { "[Your GitHub Pages URL]" })
💻 Source code: $repoUrl

Built with HTML5, CSS3, and JavaScript
#WebDevelopment #FileSharing #JavaScript #OpenSource #TechInnovation #WebDesign #UserExperience
"@

    $linkedinPost | Out-File -FilePath "linkedin-post.txt" -Encoding UTF8
    Write-Host "LinkedIn post content saved to 'linkedin-post.txt'" -ForegroundColor Green

} catch {
    Write-Host ""
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Deployment failed. Please check the error above and try again." -ForegroundColor Yellow
}

Write-Host ""
Read-Host "Press Enter to exit"