-- =============================================================================
-- KEYMAPS - Atajos de teclado
-- =============================================================================

local function map(mode, lhs, rhs, opts)
  opts = opts or {}
  opts.desc = opts.desc or ""
  vim.keymap.set(mode, lhs, rhs, opts)
end

-- Basic keymaps
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic quickfix list" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Window navigation
map("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus left" })
map("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus right" })
map("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus down" })
map("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus up" })

-- Scroll with centering
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down with centering" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up with centering" })

-- Buffer management
map("n", "<leader>c>", ":bd<CR>", { noremap = true, silent = true, desc = "Close current buffer" })
map("n", "<leader>qq", ":bd<CR>", { noremap = true, silent = true, desc = "Close current file" })

-- Insert new line with Ctrl+j
map("i", "<C-j>", "<CR>", { desc = "Insert new line" })

