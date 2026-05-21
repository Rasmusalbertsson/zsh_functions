autoload -Uz compinit
compinit

autoload -U colors && colors
PROMPT='%F{green}%n@%m%f %F{blue}%~%f %# '

# Load optional plugins if they are installed
[[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
  source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

[[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
  source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Load custom shell functions
[[ -f ~/.zsh_functions ]] && source ~/.zsh_functions

# Basic aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias open='xdg-open'

# Kubernetes aliases
alias k='kubectl'
alias kx='kubectx'
alias kn='kubens'

# History settings
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY

# Optional fzf shell integration
command -v fzf >/dev/null 2>&1 && eval "$(fzf --zsh)"
