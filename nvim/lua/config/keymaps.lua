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
map("n", "<leader>s", ":w<CR>", { desc = "Save file"})

map("n", "<A-h>", "<C-w><C-h>", { desc = "Move focus left" })
map("n", "<A-l>", "<C-w><C-l>", { desc = "Move focus right" })
map("n", "<A-j>", "<C-w><C-j>", { desc = "Move focus down" })
map("n", "<A-k>", "<C-w><C-k>", { desc = "Move focus up" })

-- Scroll with centering
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down with centering" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up with centering" })

-- Insert new line with Ctrl+j
map("i", "<C-j>", "<CR>", { desc = "Insert new line" })

-- Buffer management
map("n", "<leader>qq", ":bd<CR>", { noremap = true, silent = true, desc = "Close current file" })
map("n", "<leader>bn", ":bn<CR>", { noremap = true, silent = true, desc = "Next buffer" })
map("n", "<leader>bp", ":bp<CR>", { noremap = true, silent = true, desc = "Previous buffer" })

--OIL
vim.keymap.set("n", "<leader>bq", '<Esc>:%bdelete|edit #|normal`"<Return>', { desc = "Delete other buffers but the current one" })

-- Neotree
map("n", "<leader>e", "<Cmd>Neotree<CR>")

