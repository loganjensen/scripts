#!/usr/bin/env zsh
# git/aliases.zsh - Git shortcuts
# Note: oh-my-zsh git plugin may already define some of these

# Basic git commands
alias gs="git status"
alias ga="git add"
alias gaa="git add ."
alias gc="git commit"
alias gcm="git commit -m"
alias gp="git push"
alias gl="git pull"
alias gf="git fetch"

# Branching
alias gb="git branch"
alias gba="git branch -a"
alias gco="git checkout"
alias gcob="git checkout -b"

# Viewing changes
alias gd="git diff"
alias gds="git diff --staged"
alias glog="git log --oneline --decorate --graph"
alias glogall="git log --oneline --decorate --graph --all"

# Stashing
alias gst="git stash"
alias gstp="git stash pop"
alias gstl="git stash list"

# Remote
alias grom="git remote -v"
alias gpom="git push origin main"
alias gplom="git pull origin main"

# Undo/Reset (use with caution)
alias grh="git reset --hard"
alias grhh="git reset --hard HEAD"
