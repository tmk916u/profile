# Dotfiles

macOS 用の設定ファイル管理リポジトリ

## クイックスタート

```bash
git clone https://github.com/<your-username>/dotfiles.git ~/dotfiles
cd ~/dotfiles
./setup.sh
```

## セットアップオプション

| オプション | 説明 |
|---|---|
| `--skip-packages` | パッケージインストールをスキップ |
| `--skip-links` | シンボリックリンク作成をスキップ |
| `--skip-tools` | ツールインストールをスキップ |
| `--links-only` | シンボリックリンクのみ作成 |
| `--setup-ssh` | GitHub用SSH鍵を設定 |

```bash
# 例: シンボリックリンクのみ作成
./setup.sh --links-only

# 例: SSH設定も実行
./setup.sh --setup-ssh
```

## 含まれる設定ファイル

| ファイル | 説明 |
|---|---|
| `.zshrc` | Zsh設定 (Starship, エイリアス, PATH) |
| `.tmux.conf` | tmux設定 (vi風キーバインド) |
| `.vimrc` | Vim設定 (日本語エンコーディング対応) |
| `config/nvim/` | Neovim設定 (Lua, lazy.nvim) |
| `config/starship.toml` | Starshipプロンプト設定 (Gruvbox Dark) |

## インストールされるパッケージ

### 基本ツール

git, curl, wget, coreutils

### シェル & ターミナル

zsh, tmux, starship

### 検索 & ファイル操作

ripgrep, fd, fzf, bat, eza, tree

### ユーティリティ

jq, htop, tldr, gh (GitHub CLI), lazygit

### フォント

Hack Nerd Font

## ディレクトリ構成

```
dotfiles/
├── setup.sh                     # メインセットアップスクリプト
├── scripts/
│   ├── install-packages.sh      # パッケージインストール
│   ├── link-dotfiles.sh         # シンボリックリンク作成
│   ├── install-tools.sh         # 追加ツールインストール
│   └── setup/
│       └── setup-ssh.sh         # SSH鍵設定
├── packages/
│   └── Brewfile                 # Homebrew パッケージ定義
├── config/
│   ├── nvim/
│   │   └── init.lua             # Neovim設定
│   └── starship.toml            # Starship設定
├── .zshrc                       # Zsh設定
├── .tmux.conf                   # tmux設定
├── .vimrc                       # Vim設定
└── .gitignore
```

## 手動セットアップ

個別にリンクを作成する場合:

```bash
ln -sf ~/dotfiles/.vimrc ~/.vimrc
ln -sf ~/dotfiles/.zshrc ~/.zshrc
ln -sf ~/dotfiles/.tmux.conf ~/.tmux.conf
ln -sf ~/dotfiles/config/nvim ~/.config/nvim
ln -sf ~/dotfiles/config/starship.toml ~/.config/starship.toml
```

## キーバインド

### Neovim / Vim

| キー | 動作 |
|---|---|
| `;` / `:` | 入れ替え |
| `jj` | ノーマルモードに戻る |
| `Ctrl+h/j/k/l` | ペイン移動 |
| `Ctrl+n` | Neo-tree トグル |
| `<Space>t` | ターミナルを下部に開く |
| `<Space>ff` | Telescope ファイル検索 |
| `<Space>fg` | Telescope ライブgrep |

### tmux

| キー | 動作 |
|---|---|
| `Ctrl+h/j/k/l` | ペイン移動 |
| `Ctrl+b "` | 横分割 |
| `Ctrl+b %` | 縦分割 |
| `Ctrl+b r` | 設定リロード |
| `v` (コピーモード) | 選択開始 |
| `y` (コピーモード) | コピー |

## カスタマイズ

`~/.zshrc.local` にマシン固有の設定を追加できます（gitignore対象）。
