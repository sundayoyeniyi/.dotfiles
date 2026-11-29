#!/bin/zsh

export NVM_DIR="$HOME/.nvm"
mkdir -p "$NVM_DIR"

if [ -s "/opt/homebrew/opt/nvm/nvm.sh" ]; then
  # --no-use: the hook below selects the version once, instead of nvm.sh
  # activating the default and the hook immediately activating it again.
  . "/opt/homebrew/opt/nvm/nvm.sh" --no-use

  if [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ]; then
    . "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
  fi
fi

autoload -U add-zsh-hook

# The .nvmrc path (empty for "none") last applied in this shell. "-" means not yet applied.
typeset -g _nvm_applied_rc="-"

use_nvm_project_version() {
  if ! command -v nvm >/dev/null 2>&1; then
    return
  fi

  local nvmrc_path
  nvmrc_path="$(nvm_find_nvmrc 2>/dev/null)"

  # `nvm use` takes ~250ms, so only switch when the governing .nvmrc changes.
  if [ "$nvmrc_path" = "$_nvm_applied_rc" ]; then
    return
  fi

  if [ -n "$nvmrc_path" ]; then
    nvm use --silent >/dev/null 2>&1 || nvm install >/dev/null 2>&1
  else
    nvm use --silent default >/dev/null 2>&1 || true
  fi

  _nvm_applied_rc="$nvmrc_path"
}

add-zsh-hook chpwd use_nvm_project_version
use_nvm_project_version
