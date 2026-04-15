$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

Write-Host "Installing/updating PyInstaller..."
python -m pip install --upgrade pyinstaller

Write-Host "Building portable ScannerReport.exe..."
python -m PyInstaller `
  --noconfirm `
  --clean `
  --onefile `
  --noconsole `
  --name ScannerReport `
  scanner_report.py

Write-Host ""
Write-Host "Done. Executable:"
Write-Host "  $projectRoot\dist\ScannerReport.exe"
Write-Host ""
Write-Host "When started without arguments, the built .exe opens the local web UI in the browser."
