vim.g.mapleader = " "
local map = vim.keymap.set

-- Toggle off highlighted search

map("n", "<leader>h", "<cmd>nohls<CR>")

-- Telescope

map("n", "<leader>ff", "<cmd>Telescope find_files<CR>")
map("n", "<leader>fs", "<cmd>Telescope live_grep<CR>")
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>")

-- LSP diagnostics

map("n", "<leader>e", "<cmd>lua vim.diagnostic.open_float()<CR>")

-- Window manage

map("n", "`\\", "<cmd>vsplit<CR>")
map("n", "`-", "<cmd>split<CR>")
map("n", "``", "<C-w>w")
map("n", "`", "<C-w>")
map("n", "`1", "<cmd>only<CR>")
map("n", "`0", "<cmd>close<CR>")

-- duplicate current line

map("n", "<leader>d", "<cmd>t.<CR>")

-- terminal

map("n", "<leader>t", "<cmd>terminal<CR>")
map("t", "<Esc><Esc>", "<C-\\><C-n>")
map("t", "`h", [[<C-\><C-n><C-w>h]]) -- Jump left
map("t", "`j", [[<C-\><C-n><C-w>j]]) -- Jump down
map("t", "`k", [[<C-\><C-n><C-w>k]]) -- Jump up
map("t", "`l", [[<C-\><C-n><C-w>l]]) -- Jump right
map("t", "``", [[<C-\><C-n><C-w>w]])

vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter" }, {
  pattern = "term://*",
  callback = function()
    vim.cmd("startinsert")
  end,
})

-- Quick save

map("n", "<leader>w", "<cmd>w<CR>")

-- Quit

map("n", "<leader>q", "<cmd>q<CR>")
