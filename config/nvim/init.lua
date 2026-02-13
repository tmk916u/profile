-- ============================================================
-- init.lua - Neovim Configuration
-- ============================================================

-- リーダーキー設定（プラグインより前に設定）
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ============================================================
-- 基本設定
-- ============================================================
local opt = vim.opt

-- 文字コード
opt.encoding = "utf-8"
opt.fileencodings = { "utf-8", "iso-2022-jp", "euc-jp", "sjis" }

-- 行番号
opt.number = true
opt.relativenumber = true

-- インデント
opt.autoindent = true
opt.smartindent = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true

-- 検索
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- 表示
opt.termguicolors = true
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.signcolumn = "yes"
opt.wrap = false
opt.list = true
opt.listchars = { tab = "▸ ", trail = "·", extends = ">", precedes = "<" }

-- 操作
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.hidden = true
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.updatetime = 250
opt.splitbelow = true
opt.splitright = true

-- ============================================================
-- キーマップ
-- ============================================================
local keymap = vim.keymap.set

-- ; と : を入れ替え
keymap("n", ";", ":", { noremap = true })
keymap("n", ":", ";", { noremap = true })

-- jjでノーマルモードに戻る
keymap("i", "jj", "<Esc>", { noremap = true })

-- ペイン移動
keymap("n", "<C-h>", "<C-w>h", { noremap = true })
keymap("n", "<C-j>", "<C-w>j", { noremap = true })
keymap("n", "<C-k>", "<C-w>k", { noremap = true })
keymap("n", "<C-l>", "<C-w>l", { noremap = true })

-- 検索ハイライト解除
keymap("n", "<Esc><Esc>", ":nohlsearch<CR>", { noremap = true, silent = true })

-- ターミナルを下部に開く
keymap("n", "<Leader>t", ":split | terminal<CR>:resize 15<CR>i", { noremap = true, silent = true })

-- ============================================================
-- プラグインマネージャー (lazy.nvim)
-- ============================================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- プラグイン定義
require("lazy").setup({
  -- カラースキーム (Gruvbox)
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    config = function()
      vim.cmd("colorscheme gruvbox")
    end,
  },

  -- ファイルツリー
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      { "<C-n>", "<cmd>Neotree toggle<CR>", desc = "Toggle Neo-tree" },
    },
  },

  -- Telescope (ファジーファインダー)
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<Leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
      { "<Leader>fg", "<cmd>Telescope live_grep<CR>",  desc = "Live grep" },
      { "<Leader>fb", "<cmd>Telescope buffers<CR>",    desc = "Buffers" },
      { "<Leader>fh", "<cmd>Telescope help_tags<CR>",  desc = "Help tags" },
    },
  },

  -- ステータスライン
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = { theme = "gruvbox" },
      })
    end,
  },

  -- Git signs
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup()
    end,
  },

  -- 自動ペア
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },

  -- インデントガイド
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      require("ibl").setup()
    end,
  },

  -- Treesitter (シンタックスハイライト)
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "lua", "vim", "vimdoc", "python", "javascript",
          "typescript", "json", "yaml", "markdown", "bash",
        },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },
})
