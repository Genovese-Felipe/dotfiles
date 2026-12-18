export EDITOR="${EDITOR:-vi}"
export PYTHONSTARTUP="$HOME/.pythonrc"

alias ll='ls -alF'
alias la='ls -A'
alias ..='cd ..'
alias ...='cd ../..'

setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
