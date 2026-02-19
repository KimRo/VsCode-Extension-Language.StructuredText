#Requires -Version 5.1
$ErrorActionPreference = 'Stop'

$ExtensionDir = $PSScriptRoot
$PackageJson = Join-Path $ExtensionDir 'package.json'

# Read name and version from package.json
$pkg = Get-Content $PackageJson -Raw | ConvertFrom-Json
$Name = $pkg.name
$Version = $pkg.version
$Vsix = Join-Path $ExtensionDir "$Name-$Version.vsix"

Write-Host "==> Deploying $Name v$Version"

# Ensure vsce is available
if (-not (Get-Command vsce -ErrorAction SilentlyContinue)) {
    Write-Host "==> Installing @vscode/vsce..."
    npm install -g @vscode/vsce
}

# Ensure the VS Code CLI is available
if (-not (Get-Command code -ErrorAction SilentlyContinue)) {
    Write-Host "ERROR: 'code' command not found."
    Write-Host "  In VS Code, open the Command Palette and run:"
    Write-Host "    Shell Command: Install 'code' command in PATH"
    exit 1
}

# Package the extension
Write-Host "==> Packaging extension..."
vsce package --out $Vsix --allow-missing-repository

# Install the .vsix
Write-Host "==> Installing $Vsix..."
code --install-extension $Vsix --force

Write-Host ""
Write-Host "Done. Reload VS Code (Ctrl+Shift+P -> 'Developer: Reload Window') to activate the updated grammar."
