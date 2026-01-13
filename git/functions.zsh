#!/usr/bin/env zsh
# git/functions.zsh - Git helper functions

# Delete all local branches except main/master
gitclean() {
  echo "Deleting merged branches (excluding main/master)..."
  git branch --merged | grep -v '\*\|main\|master' | xargs -n 1 git branch -d
  echo "✓ Cleaned up merged branches"
}

# Quick commit with message
gitc() {
  if [ -z "$1" ]; then
    echo "Usage: gitc <commit message>"
    return 1
  fi
  git add .
  git commit -m "$1"
}

# Quick commit and push
gitcp() {
  if [ -z "$1" ]; then
    echo "Usage: gitcp <commit message>"
    return 1
  fi
  git add .
  git commit -m "$1"
  git push
}

# Undo last commit (keeps changes)
gitundo() {
  git reset --soft HEAD~1
  echo "✓ Undid last commit (changes kept)"
}
