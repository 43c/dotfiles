#!/usr/bin/env zsh

# get dir script runs in
readonly SCRIPT_DIR="${0:a:h}"

ZF="${HOME}/.zshrc"

if [[ ${PWD} == ${HOME} ]]; then
  echo "ERROR: run this in dotfiles dir"
  exit 1
fi

if [[ -f "./.zshrc" ]]; then
  ZPATH="${PWD}/.zshrc"
elif [[ -f "~/dotfiles/.zshrc" ]]; then
  ZPATH="~/dotfiles/.zshrc"
else
  echo "ERROR: couldn't find .zshrc to link"
  exit 1
fi

if [[ -f ${ZF} && ! -L ${ZF} ]]; then
  echo "backing up old ${ZF} ..."
  mv ${ZF} ${ZF}.bak
elif [[ -L ${ZF} ]]; then
  echo "WARNING: ${ZF} is currently linked to $(realpath ${ZF}), will be overwritten."
fi

echo "linking ${ZPATH} to ${ZF}"
ln -sf ${ZPATH} ${ZF} 

# temp force link
ln -sf ${SCRIPT_DIR}/.aliases ~/.aliases
ln -sf ${SCRIPT_DIR}/.fzfrc ~/.fzfrc
