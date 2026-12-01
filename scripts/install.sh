#! /usr/bin/env bash
set -e

OS_NAME=$(uname -s)

# Installing tpm for tmux
TPM_PATH="${HOME}/.tmux/plugins/tpm"
[[ -e "${TPM_PATH}" ]] || git clone "https://github.com/tmux-plugins/tpm" "${TPM_PATH}"

cd "${HOME}/.dotfiles"

# adjust .tmux.conf based on os
case $OS_NAME in
'Linux')
  cp .tmux.linux.conf .tmux.conf
  ;;
'Darwin')
  cp .tmux.mac.conf .tmux.conf
  ;;
esac

if [[ $(command -v stow) ]]; then
  stow --adopt .
fi
