#!/usr/bin/env zsh
# shell/aliases.zsh - General-purpose aliases

# Navigation shortcuts
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

# Common operations
alias ll="ls -lah"
alias la="ls -A"
alias l="ls -CF"

# Git shortcut (if not already defined by oh-my-zsh)
alias g="git"

# Quick file editing
alias zshconfig="${EDITOR:-nano} ~/.zshrc"
