export VAULT_PATH="$HOME/Library/Mobile Documents/iCloud~md~obsidian/Documents/second_brain"
export EZA_CONFIG_DIR="$HOME/.config/eza"
export PATH="$HOME/bin:$PATH"

# ==========================
# Aliases
# ==========================
alias reload-zsh="source $HOME/.zshrc"
alias edit-zsh="nvim $HOME/.zshrc"
alias v="nvim"
alias t="tmux"
alias globalenv="source ~/.python_envs/global_env/bin/activate"
alias sb="cd $VAULT_PATH"

# ==========================
# Fzf shell integration
# ==========================
source <(fzf --zsh)

export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1E1E2E,spinner:#F5E0DC,hl:#F38BA8 \
--color=fg:#CDD6F4,header:#F38BA8,info:#CBA6F7,pointer:#F5E0DC \
--color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#CBA6F7,hl+:#F38BA8 \
--color=selected-bg:#45475A \
--color=border:#6C7086,label:#CDD6F4"

# -- Use fd instead of fzf --
export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

# Use fd (https://github.com/sharkdp/fd) for listing path candidates.
# - The first argument to the function ($1) is the base path to start traversal
# - See the source code (completion.{bash,zsh}) for the details.
_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

# Use fd to generate the list for directory completion
_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}

# Fzf git integration
source ~/Dev/fzf-git.sh/fzf-git.sh

export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always --line-range :500 {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

# Advanced customization of fzf options via _fzf_comprun function
# - The first argument to the function is the name of the command.
# - You should make sure to pass the rest of the arguments to fzf.
_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd)           fzf --preview 'eza --tree --color=always {} | head -200' "$@" ;;
    export|unset) fzf --preview "eval 'echo $'{}"         "$@" ;;
    ssh)          fzf --preview 'dig {}'                   "$@" ;;
    *)            fzf --preview "bat -n --color=always --line-range :500 {}" "$@" ;;
  esac
}

# ==========================
# fzf-tab
# ==========================
autoload -U compinit; compinit
source ~/Dev/fzf-tab/fzf-tab.plugin.zsh

# ==========================
# Bat
# ==========================
export BAT_THEME="Catppuccin Mocha"

# ==========================
# Eza (better ls)
# ==========================
alias tree="eza --tree --ignore-glob='.git' -L 2"
alias ls="eza -a --ignore-glob=".git" --icons=always --group-directories-first --no-permissions --no-user"

# ==========================
# History setup
# ==========================
HISTFILE=$HOME/.zsh_history 
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# ==========================
# Keybindings
# ==========================
# vim keybinds
bindkey -v
export KEYTIMEOUT=50
# completion using arrow keys (based on history)
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# ==========================
# Sourcing
# ==========================
# Enable autosuggestions
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# Enable syntax highlighting
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ==========================
# Shell options
# ==========================
# setopt interactivecomments

# ==========================
# The Fuck
# ==========================
eval $(thefuck --alias fk)

# ==========================
# Zoxide (better cd)
# ==========================
eval "$(zoxide init zsh)"

alias cd="z"

# ==========================
# Starship prompt
# ==========================
# this code prevents starship from evaluating again resulting to recursive error
if [[ "${widgets[zle-keymap-select]#user:}" == "starship_zle-keymap-select" || \
      "${widgets[zle-keymap-select]#user:}" == "starship_zle-keymap-select-wrapped" ]]; then
    zle -N zle-keymap-select "";
fi

eval "$(starship init zsh)"
