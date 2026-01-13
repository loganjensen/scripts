#!/usr/bin/env bash
# update.sh - Update custom scripts repository
# This script pulls the latest changes and refreshes the installation

set -e  # Exit on error

SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "╔════════════════════════════════════════╗"
echo "║  Updating Scripts Repository...        ║"
echo "╚════════════════════════════════════════╝"
echo ""

# Check if we're in a git repository
if [ ! -d "${SCRIPTS_DIR}/.git" ]; then
  echo "❌ Error: Not a git repository"
  echo "   ${SCRIPTS_DIR} is not a git repository"
  exit 1
fi

# Store current branch
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
echo "Current branch: ${CURRENT_BRANCH}"

# Check for uncommitted changes
if ! git diff-index --quiet HEAD -- 2>/dev/null; then
  echo "⚠️  Warning: You have uncommitted changes"
  echo ""
  read -p "Continue with update? (y/n) " -n 1 -r
  echo ""
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Update cancelled"
    exit 0
  fi
fi

# Pull latest changes
echo "Pulling latest changes..."
if git pull origin "${CURRENT_BRANCH}"; then
  echo "✓ Successfully pulled latest changes"
else
  echo "❌ Failed to pull changes"
  exit 1
fi

# Make bin scripts executable
if [ -d "${SCRIPTS_DIR}/bin" ]; then
  find "${SCRIPTS_DIR}/bin" -type f -not -name ".*" -exec chmod +x {} \;
  echo "✓ Updated bin/ script permissions"
fi

# Check for new topics
if [ -f "${SCRIPTS_DIR}/.enabled_topics" ]; then
  echo "✓ .enabled_topics is configured"
else
  echo "⚠️  Warning: .enabled_topics not found"
fi

echo ""
echo "╔════════════════════════════════════════╗"
echo "║         Update Complete!               ║"
echo "╚════════════════════════════════════════╝"
echo ""
echo "To reload scripts, either:"
echo "  1. Open a new terminal window"
echo "  2. Run: source ~/.zshrc"
echo ""
