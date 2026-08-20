# PowerShell script to push code to GitHub
# Usage: .\push-to-github.ps1 -message "Your commit message"

param(
    [Parameter(Mandatory=$true)]
    [string]$message,
    
    [Parameter(Mandatory=$false)]
    [string]$branch = "main"
)

# Change to the script's directory (repository root)
Set-Location $PSScriptRoot

# Check if git is installed
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Error: Git is not installed or not in PATH" -ForegroundColor Red
    exit 1
}

# Check if we're in a git repository
if (-not (Test-Path .git)) {
    Write-Host "Error: Not in a git repository. Please run this from your project root." -ForegroundColor Red
    exit 1
}

try {
    # Display current status
    Write-Host "Current Git Status:" -ForegroundColor Cyan
    git status

    Write-Host "`n" -ForegroundColor Green
    Write-Host "Adding all changes..." -ForegroundColor Yellow
    git add .

    Write-Host "Committing changes with message: '$message'" -ForegroundColor Yellow
    git commit -m $message

    Write-Host "Pushing to branch: '$branch'" -ForegroundColor Yellow
    git push origin $branch

    Write-Host "`n✓ Successfully pushed to GitHub!" -ForegroundColor Green
}
catch {
    Write-Host "Error during push: $_" -ForegroundColor Red
    exit 1
}
