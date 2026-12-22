########################################
# zinit
########################################
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

########################################
# Plugins
########################################
zinit wait lucid for \
    atinit"zmodload -F zsh/param/private b:private; ZINIT[COMPINIT_OPTS]=-C; zicompinit; zicdreplay" \
        zdharma-continuum/fast-syntax-highlighting \
    blockf \
        zsh-users/zsh-completions \
    atload"!_zsh_autosuggest_start" \
        zsh-users/zsh-autosuggestions

########################################
# Shell basics
########################################
# History
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=10000
setopt share_history hist_ignore_all_dups hist_ignore_space hist_reduce_blanks extended_history

# Directories
setopt auto_cd auto_pushd pushd_ignore_dups pushdminus

# ls colors (macOS)
export CLICOLOR=1
export LSCOLORS="Gxfxcxdxbxegedabagacad"

# Up/down arrows: search history for what you've already typed
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search;   bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search; bindkey '^[OB' down-line-or-beginning-search

# Completion: interactive menu and case-insensitive matching
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

########################################
# Environment
########################################
# Homebrew (Apple Silicon) + rustup
brew_prefix="$(brew --prefix)"
export PATH="$brew_prefix/opt/rustup/bin:$brew_prefix/bin:$PATH"

# fnm (after PATH so its node takes precedence over Homebrew's)
eval "$(fnm env --use-on-cd --shell zsh)"

# Editor: use the customvim config everywhere (git, crontab, etc.)
export NVIM_APPNAME='customvim'
export EDITOR='nvim'

bindkey -e # Default emacs mode. zsh applies automatically vim mode when EDITOR includes "vim" text

########################################
# Prompt
########################################
eval "$(starship init zsh)"

########################################
# Aliases
########################################
alias ls='eza --icons'
alias l='eza -lah --icons'
alias ll='eza -lh --icons'
alias la='eza -lAh --icons'

# Neovim with the LazyVim config
alias lvim="NVIM_APPNAME='lazyvim' nvim"

# Dotfiles bare repo
alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# Delete local branches whose remote is gone
alias gitprune="git fetch --all --prune && git branch -vv | awk '/: gone]/{print (\$1==\"*\" ? \$2 : \$1)}' | xargs git branch -D"

