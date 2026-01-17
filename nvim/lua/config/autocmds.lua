-- =============================================================================
-- AUTOCMDS - Comandos automáticos
-- =============================================================================

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Clear search highlight when leaving search mode
vim.api.nvim_create_autocmd("CmdlineLeave", {
  pattern = "[/?]",
  callback = function()
    vim.schedule(function()
      vim.cmd.nohlsearch()
    end)
  end,
})
