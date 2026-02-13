#!/bin/bash
# ============================================================
# setup-ssh.sh - GitHub用SSH鍵の設定
# ============================================================
set -euo pipefail

echo "🔑 SSH鍵を設定します..."

SSH_DIR="$HOME/.ssh"
SSH_KEY="$SSH_DIR/id_ed25519"

mkdir -p "$SSH_DIR"
chmod 700 "$SSH_DIR"

if [[ -f "$SSH_KEY" ]]; then
    echo "  ⚠️  SSH鍵は既に存在します: $SSH_KEY"
    echo "  スキップします"
else
    read -rp "  GitHub用メールアドレスを入力: " email
    ssh-keygen -t ed25519 -C "$email" -f "$SSH_KEY"
    eval "$(ssh-agent -s)"
    ssh-add "$SSH_KEY"

    echo ""
    echo "  📋 以下の公開鍵をGitHubに登録してください:"
    echo "  https://github.com/settings/keys"
    echo ""
    cat "${SSH_KEY}.pub"
    echo ""

    # macOSの場合はクリップボードにコピー
    if command -v pbcopy &> /dev/null; then
        cat "${SSH_KEY}.pub" | pbcopy
        echo "  ✅ 公開鍵をクリップボードにコピーしました"
    fi
fi

# SSH config
if ! grep -q "github.com" "$SSH_DIR/config" 2>/dev/null; then
    cat >> "$SSH_DIR/config" << EOF

Host github.com
  AddKeysToAgent yes
  UseKeychain yes
  IdentityFile $SSH_KEY
EOF
    chmod 600 "$SSH_DIR/config"
    echo "  ✅ SSH configにGitHub設定を追加しました"
fi

echo "✅ SSH設定完了"
