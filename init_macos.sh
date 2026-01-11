#!/usr/bin/env zsh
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
  echo "ERROR: ${ZF} is already linked to $(realpath ${ZF})"
  exit 1
fi

echo "linking ${ZPATH} to ${ZF}"
ln -s ${ZPATH} ${ZF} 
