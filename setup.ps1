#Requires -Version 5.1
$ErrorActionPreference = "Stop"
$PackageRoot = $PSScriptRoot
Write-Host ""
Write-Host "Codemurf-agents — Paperclip import helper" -ForegroundColor Cyan
Write-Host "Package root (must contain COMPANY.md): $PackageRoot"
Write-Host ""
Write-Host "Prerequisites: Paperclip repo cloned, pnpm install, pnpm dev running, API at http://127.0.0.1:3100"
Write-Host ""
Write-Host "Run this from your Paperclip repository root:" -ForegroundColor Yellow
Write-Host ""
Write-Host "  pnpm paperclipai company import `"$PackageRoot`" --target new --new-company-name `"Codemurf Agents`" --yes"
Write-Host ""
Write-Host "Dry-run preview:" -ForegroundColor Yellow
Write-Host "  pnpm paperclipai company import `"$PackageRoot`" --target new --dry-run"
Write-Host ""
