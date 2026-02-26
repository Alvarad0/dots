-- =============================================================================
-- PLUGINS - Configuración de plugins
-- =============================================================================

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error("Error cloning lazy.nvim:\n" .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

local plugin_specs = {
  { import = "plugins.colorscheme" },
  { import = "plugins.indent" },
  { import = "plugins.telescope" },
  { import = "plugins.oil" },
  { import = "plugins.lsp" },
  { import = "plugins.blink" },
  { import = "plugins.treesitter" },
  { import = "plugins.treesitter-textobjects" },
  { import = "plugins.comments" },
  { import = "plugins.render-markdown" },
  { import = "plugins.mini" },
  { import = "plugins.flash" },
  { import = "plugins.which-key" },
  { import = "plugins.neo-tree" },
  { import = "plugins.smear_cursor" },
  { import = "plugins.vim-visual-multi" },
  { import = "plugins.obsidian" },

}

require("lazy").setup(plugin_specs, {
  ui = {
    icons = {
      cmd = "",
      config = "",
      event = "",
      ft = "",
      init = "",
      keys = "",
      plugin = "",
      runtime = "",
      require = "",
      source = "",
      start = "",
      task = "",
      lazy = "",
    },
  },
})
