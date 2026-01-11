#!/usr/bin/env zsh

# export editor stuff
export EDITOR="nvim"

# fzf
eval "$(fzf --zsh)"

# init starship
eval "$(starship init zsh)"

alias zrc="${EDITOR} ~/.zshrc && source ~/.zshrc"
alias zconf="${EDITOR} ~/.zshrc"
alias zload="source ~/.zshrc"

# other rc
source ~/.aliases
source ~/.fzfrc
