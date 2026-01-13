#!/usr/bin/env bash
# install.sh - Install custom scripts repository
# This script sets up the scripts repository on a new computer

set -e  # Exit on error

SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSHRC="${HOME}/.zshrc"
LOADER_LINE="[ -f \"\${HOME}/Documents/GitHub/scripts/loader.zsh\" ] && source \"\${HOME}/Documents/GitHub/scripts/loader.zsh\""

echo "╔════════════════════════════════════════╗"
echo "║  Custom Scripts Repository Installer   ║"
echo "╚════════════════════════════════════════╝"
echo ""

# Check if already installed
if grep -q "scripts/loader.zsh" "${ZSHRC}" 2>/dev/null; then
  echo "⚠️  Already installed in ${ZSHRC}"
  echo "   Use update.sh to pull latest changes"
  exit 0
fi

# Check if .zshrc exists
if [ ! -f "${ZSHRC}" ]; then
  echo "❌ Error: ${ZSHRC} not found"
  echo "   Please ensure zsh is installed and configured"
  exit 1
fi

# Backup .zshrc
BACKUP_FILE="${ZSHRC}.backup.$(date +%Y%m%d_%H%M%S)"
cp "${ZSHRC}" "${BACKUP_FILE}"
echo "✓ Backed up .zshrc to ${BACKUP_FILE}"

# Add loader to .zshrc
echo "" >> "${ZSHRC}"
echo "# Load custom scripts from scripts repository" >> "${ZSHRC}"
echo "${LOADER_LINE}" >> "${ZSHRC}"
echo "✓ Added loader to ${ZSHRC}"

# Make bin scripts executable
if [ -d "${SCRIPTS_DIR}/bin" ]; then
  # Only make files executable, not directories
  find "${SCRIPTS_DIR}/bin" -type f -not -name ".*" -exec chmod +x {} \;
  echo "✓ Made bin/ scripts executable"
fi

# Verify .enabled_topics exists
if [ ! -f "${SCRIPTS_DIR}/.enabled_topics" ]; then
  echo "⚠️  Warning: .enabled_topics not found"
  echo "   All topics will be loaded by default"
fi

echo ""
echo "╔════════════════════════════════════════╗"
echo "║         Installation Complete!         ║"
echo "╚════════════════════════════════════════╝"
echo ""
echo "To load scripts, either:"
echo "  1. Open a new terminal window"
echo "  2. Run: source ~/.zshrc"
echo ""
echo "To customize which topics are loaded:"
echo "  Edit: ${SCRIPTS_DIR}/.enabled_topics"
echo ""
echo "For help and documentation:"
echo "  View: ${SCRIPTS_DIR}/README.md"
echo ""
