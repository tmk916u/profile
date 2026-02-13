#!/bin/bash
# ============================================================
# setup.sh - メインセットアップスクリプト
# ============================================================
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

# --- ヘルプ ---
show_help() {
    cat << EOF
使い方: ./setup.sh [オプション]

オプション:
  --skip-packages    パッケージインストールをスキップ
  --skip-links       シンボリックリンク作成をスキップ
  --skip-tools       ツールインストールをスキップ
  --links-only       シンボリックリンクのみ作成
  --setup-ssh        GitHub用SSH鍵を設定
  --help             このヘルプを表示

例:
  ./setup.sh                    # フルセットアップ
  ./setup.sh --links-only       # シンボリックリンクのみ
  ./setup.sh --setup-ssh        # SSH設定も実行
  ./setup.sh --skip-packages    # パッケージインストールをスキップ
EOF
    exit 0
}

# --- オプション解析 ---
SKIP_PACKAGES=false
SKIP_LINKS=false
SKIP_TOOLS=false
LINKS_ONLY=false
SETUP_SSH=false

for arg in "$@"; do
    case "$arg" in
        --skip-packages) SKIP_PACKAGES=true ;;
        --skip-links)    SKIP_LINKS=true ;;
        --skip-tools)    SKIP_TOOLS=true ;;
        --links-only)    LINKS_ONLY=true ;;
        --setup-ssh)     SETUP_SSH=true ;;
        --help)          show_help ;;
        *)
            echo "❌ 不明なオプション: $arg"
            show_help
            ;;
    esac
done

# --- メイン処理 ---
echo "============================================================"
echo "  🚀 Dotfiles セットアップ"
echo "  OS: $(uname -s) ($(uname -m))"
echo "  DIR: $DOTFILES_DIR"
echo "============================================================"
echo ""

if [[ "$LINKS_ONLY" == true ]]; then
    bash "$DOTFILES_DIR/scripts/link-dotfiles.sh"
else
    # 1. パッケージインストール
    if [[ "$SKIP_PACKAGES" == false ]]; then
        bash "$DOTFILES_DIR/scripts/install-packages.sh"
        echo ""
    fi

    # 2. シンボリックリンク作成
    if [[ "$SKIP_LINKS" == false ]]; then
        bash "$DOTFILES_DIR/scripts/link-dotfiles.sh"
        echo ""
    fi

    # 3. 追加ツールインストール
    if [[ "$SKIP_TOOLS" == false ]]; then
        bash "$DOTFILES_DIR/scripts/install-tools.sh"
        echo ""
    fi
fi

# オプション: SSH設定
if [[ "$SETUP_SSH" == true ]]; then
    bash "$DOTFILES_DIR/scripts/setup/setup-ssh.sh"
    echo ""
fi

echo "============================================================"
echo "  ✅ セットアップ完了!"
echo ""
echo "  次のステップ:"
echo "    1. ターミナルを再起動するか 'source ~/.zshrc' を実行"
echo "    2. Neovimを開いてプラグインが自動インストールされるのを確認"
echo "    3. 必要に応じて ~/.zshrc.local に個人設定を追加"
echo "============================================================"
