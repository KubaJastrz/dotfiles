autoload -U colors && colors

# Prompt
# autoload -Uz promptinit
export PS1="%B%{$fg[blue]%}%~%f \$%b "

# Aliases
[ -f "$HOME/.config/aliasrc" ] && source "$HOME/.config/aliasrc"

# Completion
autoload -Uz compinit
zstyle ':completion:*' menu select
setopt COMPLETE_ALIASES
zstyle ':completion:complete:*' gain-privileges 1
zmodload zsh/complist
compinit

# History
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N donw-line-or-beginning-search

[[ -n "${key[Up]}"   ]] && bindkey -- "${key[Up]}"    up-line-or-beginning-search
[[ -n "${key[Down]}" ]] && bindkey -- "${key[Down]}"  down-line-or-beginning-search
