#!/usr/bin/env zsh
# enable some features
autoload -Uz compinit
compinit

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '\C-x\C-e' edit-command-line

setopt EXTENDED_GLOB
setopt HIST_VERIFY


# export editor stuff
export EDITOR="nvim"

HISTFILE=$XDG_CONFIG_HOME/zsh_hist/.hist_zsh
HISTSIZE=5000000
SAVEHIST=$HISTSIZE

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
eval "$(ssh-agent -s)" > /dev/null

# HISTORY
setopt EXTENDED_HISTORY          # Write the history file in the ':start:elapsed;command' format.
setopt HIST_EXPIRE_DUPS_FIRST    # Expire a duplicate event first when trimming history.
setopt HIST_FIND_NO_DUPS         # Do not display a previously found event.
setopt HIST_IGNORE_ALL_DUPS      # Delete an old recorded event if a new event is a duplicate.
setopt HIST_IGNORE_DUPS          # Do not record an event that was just recorded again.
setopt HIST_IGNORE_SPACE         # Do not record an event starting with a space.
setopt HIST_SAVE_NO_DUPS         # Do not write a duplicate event to the history file.
setopt SHARE_HISTORY             # Share history between all sessions.
# END HISTORY

# initialize vim for zsh here so we override bindings with fzf specific
source ~/dev/zsh-vi-mode/zsh-vi-mode.plugin.zsh
set -o vi

# fzf
source <(fzf --zsh)

# init starship
if [[ "${widgets[zle-keymap-select]#user:}" == "starship_zle-keymap-select" || \
      "${widgets[zle-keymap-select]#user:}" == "starship_zle-keymap-select-wrapped" ]]; then
    zle -N zle-keymap-select "";
fi

eval "$(starship init zsh)"

# zoxide
eval "$(zoxide init zsh --cmd cd)"

# zsh specific alias
alias zrc="${EDITOR} ${ZDOTDIR}/.zshrc && source ${ZDOTDIR}/.zshrc"
alias zconf="${EDITOR} ${ZDOTDIR}/.zshrc"
alias zload="source ${ZDOTDIR}/.zshrc"

# sourcing commons
source ${XDG_CONFIG_HOME}/commons-sh/.aliases
source ${XDG_CONFIG_HOME}/commons-sh/.fzfrc

# bun completions
[ -s "/home/dev/.bun/_bun" ] && source "/home/dev/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export GOBIN="$HOME/go/bin"
export PATH="$GOBIN:$PATH"

# go
export PATH=$PATH:/usr/local/go/bin

. "$HOME/.local/bin/env"

# userenv
if [ -f ~/.config/43c/.envrc ]; then
  source ~/.config/43c/.envrc
fi

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# disco
# export DISCO_SEND="/home/dev/tmp/disco/shell/disco-send.py"
# export DISCO_HOME="/home/dev/.disco"
# source "/home/dev/tmp/disco/shell/disco.zsh"

# claude code stuff
export CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN=1
