# Run this script after installing Git to initialize the repo and create the first commit.
# Usage: From project root, run: .\scripts\first-commit.ps1

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot\..

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git is not installed or not in PATH. Install from https://git-scm.com/download/win then try again."
    exit 1
}

if (Test-Path .git) {
    Write-Host "Git is already initialized."
} else {
    git init
    Write-Host "Git initialized."
}

git add .
git status
git commit -m "Initial commit: Astro portfolio for Tharini Dasanayaka"
Write-Host "First commit created."
