#!/usr/bin/env bash

# add stuff to path
export PATH="$PATH:/home/linuxbrew/.linuxbrew/bin"  # brew
export PATH="$PATH:~/dotfiles/scripts"  # custom scripts

# user custom
export EDITOR=vim

# Set up fzf key bindings and fuzzy completion
eval "$(fzf --bash)"

# alias for fzf stuff
alias fzfb="fzf --preview 'bat --color=always --style=numbers --line-range=:500 {}'"
