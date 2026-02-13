#!/bin/bash
# ============================================================
# link-dotfiles.sh - シンボリックリンク作成
# ============================================================
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "🔗 シンボリックリンクを作成します..."

# リンク作成関数
create_link() {
    local src="$1"
    local dest="$2"

    if [[ -e "$dest" ]] && [[ ! -L "$dest" ]]; then
        echo "  📋 バックアップ: $dest → ${dest}.backup"
        mv "$dest" "${dest}.backup"
    fi

    ln -sf "$src" "$dest"
    echo "  ✅ $dest → $src"
}

# --- ホームディレクトリのドットファイル ---
create_link "$DOTFILES_DIR/.zshrc"      "$HOME/.zshrc"
create_link "$DOTFILES_DIR/.vimrc"      "$HOME/.vimrc"
create_link "$DOTFILES_DIR/.tmux.conf"  "$HOME/.tmux.conf"

# --- .config 以下 ---
mkdir -p "$HOME/.config"

create_link "$DOTFILES_DIR/config/nvim"          "$HOME/.config/nvim"
create_link "$DOTFILES_DIR/config/starship.toml" "$HOME/.config/starship.toml"

echo "✅ シンボリックリンク作成完了"
