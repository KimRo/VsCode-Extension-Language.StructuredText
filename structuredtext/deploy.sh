#!/usr/bin/env bash
set -euo pipefail

EXTENSION_DIR="$(cd "$(dirname "$0")" && pwd)"
PACKAGE_JSON="$EXTENSION_DIR/package.json"

# Read name and version from package.json
NAME=$(node -p "require('$PACKAGE_JSON').name")
VERSION=$(node -p "require('$PACKAGE_JSON').version")
VSIX="$EXTENSION_DIR/${NAME}-${VERSION}.vsix"

echo "==> Deploying $NAME v$VERSION"

# Ensure vsce is available
if ! command -v vsce &>/dev/null; then
  echo "==> Installing @vscode/vsce..."
  npm install -g @vscode/vsce
fi

# Ensure the VS Code CLI is available
if ! command -v code &>/dev/null; then
  echo "ERROR: 'code' command not found."
  echo "  In VS Code, open the Command Palette and run:"
  echo "    Shell Command: Install 'code' command in PATH"
  exit 1
fi

# Package the extension
echo "==> Packaging extension..."
vsce package --out "$VSIX" --allow-missing-repository

# Install the .vsix
echo "==> Installing $VSIX..."
code --install-extension "$VSIX" --force

echo ""
echo "Done. Reload VS Code (Ctrl+Shift+P → 'Developer: Reload Window') to activate the updated grammar."
