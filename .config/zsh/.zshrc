# Prompt
autoload -U colors && colors
export PS1="%B%{$fg[blue]%}%~%f \$%b "

# Aliases
[ -f "${XDG_CONFIG_HOME:-$HOME/.config}/aliasrc" ] && source "${XDG_CONFIG_HOME:-$HOME/.config}/aliasrc"

# Completion
autoload -Uz compinit
zstyle ':completion:*' menu select
setopt COMPLETE_ALIASES
zstyle ':completion:complete:*' gain-privileges 1
zmodload zsh/complist
compinit
_comp_options+=(globdots) # include hidden files

# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=$HOME/.cache/zsh/history

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N donw-line-or-beginning-search

[[ -n "${key[Up]}"   ]] && bindkey -- "${key[Up]}"    up-line-or-beginning-search
[[ -n "${key[Down]}" ]] && bindkey -- "${key[Down]}"  down-line-or-beginning-search

# Reverse search
bindkey -v
bindkey '^R' history-incremental-search-backward

# Edit line in vim with ctrl-e
autoload edit-command-line
zle -N edit-command-line
bindkey '^e' edit-command-line

# Set up nvm
export NVM_LAZY_LOAD=true
export NVM_LAZY_LOAD_EXTRA_COMMANDS=('yarn')
source "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/zsh-nvm/zsh-nvm.plugin.zsh"
