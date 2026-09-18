# One-command publisher for Windows PowerShell.
# Run this on YOUR LAPTOP, not from the sandbox.

$ErrorActionPreference = "Stop"

$RepoUrl = "https://github.com/anshumaan-cse/deepfake-frequency-domain-analysis.git"
Set-Location -Path (Split-Path -Parent $MyInvocation.MyCommand.Path)

# Ensure remote exists
$existing = git remote get-url origin 2>$null
if (-not $existing) {
  git remote add origin $RepoUrl
  Write-Host "Added remote: $RepoUrl"
} else {
  Write-Host "Remote origin already set: $existing"
}

git branch -M main
git push -u origin main
Write-Host "Done. Visit: https://github.com/anshumaan-cse/deepfake-frequency-domain-analysis"
