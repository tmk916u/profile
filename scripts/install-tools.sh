#!/bin/bash
# ============================================================
# install-tools.sh - 追加ツールインストール
# ============================================================
set -euo pipefail

echo "🔧 追加ツールをインストールします..."

# --- Nerd Fonts (Hack) ---
# Brewfileでインストール済みの場合はスキップ
if ! fc-list 2>/dev/null | grep -qi "Hack Nerd" && \
   ! system_profiler SPFontsDataType 2>/dev/null | grep -qi "Hack Nerd"; then
    echo "  フォントはBrewfileからインストールされます"
fi

# --- fzf キーバインド ---
if command -v fzf &> /dev/null; then
    echo "  🔍 fzf のシェル統合を設定中..."
    # fzf 0.48+ は --zsh フラグで自動設定
fi

# --- Neovim プラグイン ---
if command -v nvim &> /dev/null; then
    echo "  📝 Neovim プラグインを同期中..."
    nvim --headless "+Lazy! sync" +qa 2>/dev/null || true
fi

echo "✅ 追加ツールインストール完了"
