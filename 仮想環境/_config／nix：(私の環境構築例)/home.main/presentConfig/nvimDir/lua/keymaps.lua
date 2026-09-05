vim.g.mapleader = " " -- リーダーキー(スペース記号)。

local map = vim.keymap.set

map("n", "<leader>w", "<cmd>w<CR>")
map("n", "<leader>q", "<cmd>q<CR>")

map("n", "<Esc>", "<cmd>noh<CR>")

-- ファイルエクスプローラ
map("n", "<leader>e", ":Lexplore<cr>", {silent = true})

-- 画面分割後の画面間移動設定
map("n", "<C-h>", "<C-w>h", { desc = "左ウィンドウへ" })
map("n", "<C-j>", "<C-w>j", { desc = "下ウィンドウへ" })
map("n", "<C-k>", "<C-w>k", { desc = "上ウィンドウへ" })
map("n", "<C-l>", "<C-w>l", { desc = "右ウィンドウへ" })

-- バッファの移動
map('n', '<C-b>', '<cmd>bprev<CR>', { desc = "次のバッファ" })
map('n', '<C-n>', '<cmd>bnext<CR>', { desc = "前のバッファ" })



--以上--
