#!/usr/bin/env zsh
# node/functions.zsh - Node.js/npm/yarn helper functions

# Clean install - removes node_modules and package-lock, then reinstalls
npmfresh() {
  echo "Removing node_modules and package-lock.json..."
  rm -rf node_modules package-lock.json
  echo "Running npm install..."
  npm install
  echo "✓ Fresh npm install complete"
}

# Clean install for yarn
yarnfresh() {
  echo "Removing node_modules and yarn.lock..."
  rm -rf node_modules yarn.lock
  echo "Running yarn install..."
  yarn install
  echo "✓ Fresh yarn install complete"
}
