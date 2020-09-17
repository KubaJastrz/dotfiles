XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

# Prompt
autoload -U colors && colors
export PS1="%B%{$fg[blue]%}%~%f \$%b "

# Aliases
[ -f "$XDG_CONFIG_HOME/sh/aliases" ] && source "$XDG_CONFIG_HOME/sh/aliases"

# Completion
autoload -Uz compinit
zstyle ':completion:*' menu select
setopt COMPLETE_ALIASES
zstyle ':completion:complete:*' gain-privileges 1
zmodload zsh/complist
compinit
_comp_options+=(globdots) # Include hidden files

# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE="$XDG_CACHE_DIR/zsh_history"
setopt extended_history   # Record timestamp of command in HISTFILE
setopt hist_ignore_dups   # Ignore duplicated commands history list
setopt share_history      # Save command history before exiting

load() { autoload -U "$1"; zle -N "$1"; bindkey "$2" "$1"; }

# Open current command in $EDITOR
load edit-command-line '^f'

# Arrow keys search history
load  up-line-or-beginning-search  '^[[A'
load down-line-or-beginning-search '^[[B'

# Reverse search
bindkey -v
bindkey '^R' history-incremental-search-backward

# Set up nvm
if [ -f "$XDG_CONFIG_HOME/zsh-nvm/zsh-nvm.plugin.zsh" ]; then
  export NVM_LAZY_LOAD=true
  source "$XDG_CONFIG_HOME/zsh-nvm/zsh-nvm.plugin.zsh"
fi
