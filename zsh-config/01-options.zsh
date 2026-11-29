#!/bin/zsh

# setting options

#changing directories
setopt autocd
setopt cdablevars

# prompt substitution options
setopt PROMPT_SUBST
setopt CORRECT

# keep PATH entries unique, so nested shells don't keep re-adding the same folders
typeset -U path PATH

# history (macOS /etc/zshrc defaults to HISTSIZE=2000, SAVEHIST=1000)
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY       # record timestamps and durations
setopt SHARE_HISTORY          # share history between open shells
setopt HIST_IGNORE_ALL_DUPS   # drop older duplicates of a repeated command
setopt HIST_REDUCE_BLANKS
setopt HIST_IGNORE_SPACE      # commands typed with a leading space are not saved