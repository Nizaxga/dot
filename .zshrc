# Needed fd,rg,fzf,bat,lazygit,delta,neovim,rofi,zed?,sway,waybar

# ---------- History ----------
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE EXTENDED_HISTORY

# ---------- Completion ----------
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu select

# ---------- Keys ----------
bindkey -e
autoload -Uz edit-command-line; zle -N edit-command-line
bindkey '^x^e' edit-command-line
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^[[3~' delete-char
bindkey '^[[Z' reverse-menu-complete

# Up/Down: history search filtered by what you've typed (OMZ behavior)
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

# ---------- Prompt ----------
autoload -Uz vcs_info add-zsh-hook
add-zsh-hook precmd vcs_info
setopt PROMPT_SUBST
zstyle ':vcs_info:git:*' formats '%F{blue}git:(%F{red}%b%F{blue})%f '
PROMPT='%(?:%F{green}➜ :%F{red}➜ ) %B%F{cyan}%c%f%b ${vcs_info_msg_0_}'

# ---------- Env ----------
export MANPAGER="nvim +Man!"
export EDITOR='nvim'
export VISUAL='nvim'

# ---------- Aliases ----------
alias vim=nvim
alias ls="ls -lhG"
alias ll="ls -a"
alias du="du -ch -d 1"
alias l="tree -aph -L 2"
alias lg=lazygit
alias cat="bat -p"
alias :q="exit"

eval "$(fzf --zsh)"

# ---------- Python venv ----------
ve() {
    if ! . .venv/bin/activate &>/dev/null; then
        echo "No .venv found, Create one..."
        python3 -m venv .venv
        . .venv/bin/activate
    fi
}
alias de="deactivate"

# ---------- Scripts ----------
alias fsort="~/.dot/Scripts/fsort.sh"
alias clip="~/.dot/Scripts/copy-file.sh"
alias prime="~/.dot/Scripts/primes.out"
