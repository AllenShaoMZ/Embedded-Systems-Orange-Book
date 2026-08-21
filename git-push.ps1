$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

# 1. Check git
$git = Get-Command git -ErrorAction SilentlyContinue
if (-not $git) {
    Write-Host "ERROR: git not found. Install Git for Windows first." -ForegroundColor Red
    Write-Host "Download: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

Set-Location $root

# 2. Init repository if needed
if (-not (Test-Path (Join-Path $root ".git"))) {
    Write-Host "Initializing git repository..." -ForegroundColor Cyan
    git init
}

# 3. Warn if user identity is not configured
$userName = git config user.name
$userEmail = git config user.email
if (-not $userName -or -not $userEmail) {
    Write-Host "WARNING: git identity not configured." -ForegroundColor Yellow
    Write-Host "Set it once with:" -ForegroundColor Yellow
    Write-Host '  git config --global user.name "Your Name"' -ForegroundColor Yellow
    Write-Host '  git config --global user.email "you@example.com"' -ForegroundColor Yellow
}

# 4. Stage and commit (respects .gitignore)
Write-Host "Staging files..." -ForegroundColor Cyan
git add -A

Write-Host "Committing..." -ForegroundColor Cyan
git commit -m "docs: add embedded development orange book (33 chapters + 4 appendices)"

# 5. Push (if a remote is configured)
$remote = (git remote | Select-Object -First 1)
if ($remote) {
    $branch = git rev-parse --abbrev-ref HEAD
    Write-Host "Pushing to remote '$remote' branch '$branch'..." -ForegroundColor Cyan
    git push -u $remote $branch
    Write-Host "Pushed successfully." -ForegroundColor Green
}
else {
    Write-Host "" -ForegroundColor Yellow
    Write-Host "No remote repository configured." -ForegroundColor Yellow
    Write-Host "Add one with:" -ForegroundColor Yellow
    Write-Host '  git remote add origin <your-repo-url>' -ForegroundColor Yellow
    Write-Host '  git push -u origin main' -ForegroundColor Yellow
}

Write-Host "Done." -ForegroundColor Green
