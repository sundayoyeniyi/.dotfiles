#!/bin/zsh

#command prompt aliases
alias ll='ls -lrt'
alias la='ls -lart'
alias hi=history

#homebrew aliases
alias bd='brew doctor'
alias bu='brew update'
alias bi='brew install'
alias bs='brew search'

#git aliases
alias gi='git init'
alias gc='git clone'
alias gb='git branch'
alias gs='git status -sb'
alias ga='git add -A'
alias gcm='git commit -m'
alias gpl='git pull'
alias gps='git push'
alias gf='git fetch'
alias gl='git log'
alias gplm='git pull origin master'
alias gplgm='git pull github master'
alias gphm='git push origin master'
alias gphgm='git push github master'
alias grv='git remote -v'
alias gsm='git switch master && git pull --ff-only origin master && repository-intelligence-refresh'

#gradlew aliases
alias gcb='./gradlew clean build'
alias gab='./gradlew application:bootRun'
alias gstart='./gradlew startserver'
alias grestart='./gradlew restartserver'
alias gstop='./gradlew stopserver'

#IDE aliases
alias vs='code .'
alias cx='codex .'

#Script aliases
alias vall='./scripts/validate-local.sh --all'
alias start='./scripts/start-server.sh'
alias stop='./scripts/stop-server.sh'

#Docker aliases
alias dps='docker ps -a'

#Python aliases
alias py='python3'

#dotfiles aliases
# Pull the install clone (fast-forward only) and refresh symlinks. Open a new shell afterwards.
alias dotsync='git -C ~/.dotfiles pull --ff-only && ~/.dotfiles/bin/symlink_installer.sh'
