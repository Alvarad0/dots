-- =============================================================================
-- INIT.LUA - Entry point de Neovim
-- =============================================================================

-- Cargar configuraciones básicas
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Cargar plugins
require("plugins.init")
