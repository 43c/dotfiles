#!/usr/bin/env zsh

# setupdot files path
local DFPATH="${0:a:h}"

# export editor stuff
export EDITOR="vim"

# load aliases
source $DFPATH/aliases

# Set up fzf key bindings and fuzzy completion
eval "$(fzf --zsh)"

# load fzf config
source $DFPATH/fzfrc

# init starship
eval "$(starship init zsh)"

# qol for editing and loading zshrc
() {
if [[ -f "$HOME/dotfiles/zshrc" ]]; then
  local ZSHRC_PATH="$HOME/dotfiles/zshrc"
else
  local ZSHRC_PATH="$HOME/.zshrc"
fi

alias zrc="$EDITOR $ZSHRC_PATH && source $ZSHRC_PATH"
alias zconf="$EDITOR $ZSHRC_PATH"
alias zload="source $ZSHRC_PATH"
}

