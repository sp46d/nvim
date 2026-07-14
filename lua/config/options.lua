local opt = vim.opt

-----------------------------------------
--- Appearance
-----------------------------------------

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.showmatch = true
opt.matchtime = 2

--- Tabs

opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.smartindent = true

--- Search

opt.ignorecase = true
opt.smartcase = true

--- Windows

opt.splitbelow = true
opt.splitright = true

--- Misc

opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.termguicolors = true
opt.updatetime = 250
opt.scrolloff = 8
