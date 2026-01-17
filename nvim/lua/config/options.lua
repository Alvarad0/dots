-- =============================================================================
-- VIM OPTIONS - Opciones básicas de Neovim
-- =============================================================================

-- Leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Sensible defaults
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.softtabstop = 4
vim.opt.mouse = "a"
vim.opt.showmode = false
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = "auto"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.inccommand = "split"
vim.opt.cursorline = true
vim.opt.scrolloff = 10
vim.opt.confirm = true
vim.opt.termguicolors = true
vim.opt.winborder = "rounded"
vim.opt.smoothscroll = true

-- Sync clipboard
vim.schedule(function()
  vim.opt.clipboard = "unnamedplus"
end)

