#!/bin/bash
# ============================================================
# install-packages.sh - パッケージインストール
# ============================================================
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "📦 パッケージをインストールします..."

if [[ "$(uname)" == "Darwin" ]]; then
    # --- macOS: Homebrew ---
    if ! command -v brew &> /dev/null; then
        echo "🍺 Homebrewをインストール中..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

        # PATHに追加
        if [[ "$(uname -m)" == "arm64" ]]; then
            eval "$(/opt/homebrew/bin/brew shellenv)"
        else
            eval "$(/usr/local/bin/brew shellenv)"
        fi
    fi

    echo "🍺 Brewfileからパッケージをインストール中..."
    brew bundle --file="$DOTFILES_DIR/packages/Brewfile"
else
    echo "⚠️  macOS以外のOSです。手動でパッケージをインストールしてください。"
    exit 1
fi

echo "✅ パッケージインストール完了"
