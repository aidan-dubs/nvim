-- Disable netrw before it loads so it never intercepts directory opens.
-- Must be set before lazy.nvim loads plugins.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- vim.opt.guicursor = "i-ci:ver30-iCursor-blinkwait300-blinkon200-blinkoff150"

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.errorbells = false

vim.opt.tabclose = "uselast,left"

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.wrap = true
vim.opt.textwidth = 100
vim.opt.formatoptions = "crqnj"
vim.opt.swapfile = true

vim.opt.undofile = true

vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8

-- Give more space for displaying messages.
-- vim.opt.cmdheight = 4

-- Having longer updatetime (default is 4000 ms = 4 s) leads to noticeable
-- delays and poor user experience.
vim.opt.updatetime = 50

vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.opt.compatible = false
vim.opt.showmatch = true
vim.opt.ignorecase = true
vim.opt.wildmode = "longest,list"
vim.opt.mouse = "a"
vim.cmd("silent! aunmenu PopUp.How-to\\ disable\\ mouse")
vim.cmd("silent! aunmenu PopUp.-2-")

vim.opt.ttyfast = true


vim.g.clipboard = 'osc52'
vim.opt.clipboard = 'unnamedplus'

vim.keymap.set("v", "<LeftRelease>", '"+ygv', { silent = true })
vim.opt.signcolumn = "yes"


vim.opt.autochdir = false
vim.opt.autoread = true
vim.opt.autowriteall = true
vim.opt.completeopt = "menu,menuone"
vim.opt.foldenable = true
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.lsp.foldexpr()"
vim.o.foldcolumn = "0" -- '0' is not bad
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
vim.opt.lazyredraw = false
vim.opt.spell = false
vim.opt.spelllang = { "en_us" }
vim.opt.cursorline = true
vim.g.editorconfig = true

vim.o.winborder = "rounded"
vim.opt.showmode = false

vim.g.scrollbar_v2_notice = false

vim.opt.title = true
