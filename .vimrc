" ============================================================
" .vimrc - Vim Configuration
" ============================================================

" --- 文字コード ---
set encoding=utf-8
set fileencodings=utf-8,iso-2022-jp,euc-jp,sjis
set fileformats=unix,dos,mac

" --- 基本設定 ---
set number                " 行番号表示
set relativenumber        " 相対行番号
set cursorline            " カーソル行ハイライト
set showcmd               " コマンド表示
set showmatch             " 対応括弧ハイライト
set laststatus=2          " ステータスライン常時表示
set ruler                 " カーソル位置表示
set wildmenu              " コマンド補完メニュー
set wildmode=longest:full,full

" --- インデント ---
set autoindent
set smartindent
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab             " タブをスペースに

" --- 検索 ---
set hlsearch              " 検索ハイライト
set incsearch             " インクリメンタル検索
set ignorecase            " 大文字小文字無視
set smartcase             " 大文字含む場合は区別
set wrapscan              " 検索をループ

" --- 表示 ---
set wrap                  " 折り返し表示
set scrolloff=5           " スクロール余白
set sidescrolloff=5
set list                  " 不可視文字表示
set listchars=tab:▸\ ,trail:·,extends:>,precedes:<

" --- 操作 ---
set backspace=indent,eol,start  " バックスペースの挙動
set clipboard=unnamed     " システムクリップボード共有
set mouse=a               " マウス有効
set hidden                " バッファ切替時に保存不要

" --- キーバインド ---
" ; と : を入れ替え
nnoremap ; :
nnoremap : ;

" jjでノーマルモードに戻る
inoremap jj <Esc>

" ペイン移動
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" 検索ハイライト解除
nnoremap <Esc><Esc> :nohlsearch<CR>

" --- バックアップ ---
set nobackup
set nowritebackup
set noswapfile
set undofile
set undodir=~/.vim/undo

" undoディレクトリ自動作成
if !isdirectory(expand('~/.vim/undo'))
  call mkdir(expand('~/.vim/undo'), 'p')
endif

" --- カラー ---
syntax enable
set termguicolors
set background=dark
