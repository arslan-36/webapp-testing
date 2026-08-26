# webapp-testing Installer for Windows (PowerShell)
$ErrorActionPreference = "Stop"

$destDir = Join-Path $Home ".gemini\config\skills\webapp-testing"
Write-Host "Installing webapp-testing to: $destDir"

if (-not (Test-Path $destDir)) {
    New-Item -ItemType Directory -Path $destDir -Force | Out-Null
}

$url = "https://raw.githubusercontent.com/arslan-36/webapp-testing/main/SKILL.md"
$destFile = Join-Path $destDir "SKILL.md"

try {
    Invoke-WebRequest -Uri $url -OutFile $destFile -UseBasicParsing
    Write-Host "Successfully installed webapp-testing to $destFile"
} catch {
    Write-Error "Failed to install skill: $_"
}
