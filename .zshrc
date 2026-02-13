# ============================================================
# .zshrc - Zsh Configuration
# ============================================================

# --- Homebrew ---
# Apple Silicon / Intel 自動判定
if [[ "$(uname -m)" == "arm64" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  eval "$(/usr/local/bin/brew shellenv)"
fi

# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt APPEND_HISTORY

# --- Completion ---
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'  # 大文字小文字を区別しない補完
zstyle ':completion:*' menu select                     # メニュー選択

# --- Key Bindings ---
bindkey -e  # Emacs風キーバインド

# --- Aliases ---
# 基本
alias ll='ls -lAFh'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias cls='clear'
alias mkdir='mkdir -p'

# Git
alias g='git'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit'
alias gcm='git commit -m'
alias gco='git checkout'
alias gb='git branch'
alias gd='git diff'
alias gds='git diff --staged'
alias gs='git status'
alias gl='git log --oneline --graph --decorate -20'
alias gp='git push'
alias gpl='git pull'

# エディタ
alias v='nvim'
alias vi='nvim'
alias vim='nvim'

# ユーティリティ
alias grep='grep --color=auto'
alias df='df -h'
alias du='du -h'
alias cat='bat --style=plain 2>/dev/null || cat'

# --- PATH ---
# ローカルバイナリ
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/bin:$PATH"

# --- Editor ---
export EDITOR='nvim'
export VISUAL='nvim'

# --- Language ---
export LANG='ja_JP.UTF-8'
export LC_ALL='ja_JP.UTF-8'

# --- Starship Prompt ---
if command -v starship &> /dev/null; then
  eval "$(starship init zsh)"
fi

# --- fzf ---
if command -v fzf &> /dev/null; then
  source <(fzf --zsh 2>/dev/null) || true
fi

# --- Local settings (gitignore対象) ---
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
