vim.opt.number = true	-- 行番号表示。
--vim.opt.relativenumber = true	-- 相対行番号。
vim.opt.relativenumber = false	-- 相対行番号。
vim.opt.wrap = true -- テキストの自動折り返しを有効。
--vim.opt.wrap = false

-- インデント設定。
vim.opt.expandtab = false	-- タブをスペースに置換しない。
vim.opt.tabstop = 4	-- タブ幅。
vim.opt.shiftwidth = 4	-- 自動インデント幅。

-- カーソルと表示
vim.opt.cursorline = true -- カーソルがある行を強調
vim.opt.cursorcolumn = true -- カーソルがある列を強調

--

vim.opt.mouse = "a"

vim.opt.encoding = "utf-8"
vim.opt.fileencodings = "utf-8,euc-jp,cp932"
-- vim.opt.clipboard:append("unnamed")
vim.opt.backspace = "indent,eol,start"
vim.opt.laststatus = 3
vim.opt.statusline = "%y"
vim.opt.showmatch = true -- 対応する括弧をハイライト表示
vim.opt.wrapscan = true
vim.opt.hlsearch = true	-- 検索時にハイライト有効化。
vim.opt.showcmd = true
vim.opt.title = true
vim.opt.foldenable = false
vim.opt.swapfile = false
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = "yes"
vim.opt.undofile = true
vim.opt.autoread = true
vim.opt.cmdheight = 0

vim.opt.termguicolors = true

-- Neovimのシステムクリップボードを有効化
vim.opt.clipboard:append('unnamedplus')	-- クリップボード共有。


-- LSP
vim.opt.completeopt = 'menuone,noselect'	-- 補完設定。
vim.diagnostic.config({virtual_text = true })

vim.cmd("set completeopt+=noselect")


-- ファイルエクスプローラ
vim.g.netrw_liststyle = 3	-- ツリー表示。
-- vim.g.netrw_banner = 0	-- トップバナー非表示。
vim.g.netrw_winsize = 25	-- 左側のサイズ。
vim.g.netrw_browse_split = 0
vim.g.netrw_altfile = 1


-- ファイルタイプ検出、プラグイン、インデントを有効化
vim.cmd("filetype plugin indent on")



--以上--
