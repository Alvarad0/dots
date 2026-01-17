return {
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    config = function()
      require("oil").setup({
        default_file_explorer = true,
        columns = { "icon" },
        view_options = {
          show_hidden = true,
          is_always_hidden = function (name)
            return name == ".." or name == ".git"
          end,
          natural_order = true,
          sort = {
            { "type", "asc" },
            { "name", "asc" }
          }
        },
        float = {
          padding = 2,
          max_width = 90,
          max_height = 25,
          border = "rounded"
        },
        keymaps = {
          ["<CR>"] = {
            function()
              local oil = require("oil")
              local entry = oil.get_cursor_entry()
              local dir = oil.get_current_dir()

              -- Only intercept files, let Oil handle directories normally
              if entry and entry.type == "file" and dir and vim.g.oil_open_in_zed then
                  local file_path = dir .. entry.name
                  vim.fn.jobstart({ "zed", file_path }, { detach = true })
                  vim.cmd("qa!")
              else
                  -- Use normal Oil behavior for directories and non-Zed contexts
                  require("oil.actions").select.callback()
              end
          end,
          },
          ["g?"] = "actions.show_help",
          ["<C-s>"] = { "actions.select", opts = { vertical = true } },
          ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
          ["<C-t>"] = { "actions.select", opts = { tab = true } },
          ["<C-p>"] = "actions.preview",
          ["<C-c>"] = "actions.close",
          ["<C-r>"] = "actions.refresh",
          ["-"] = "actions.parent",
          ["_"] = "actions.open_cwd",
          ["`"] = "actions.cd",
          ["~"] = "actions.tcd",
          ["gs"] = "actions.change_sort",
          ["gx"] = "actions.open_external",
          ["g."] = "actions.toggle_hidden",
          ["<Esc"] = "actions.close"
        },
      })
      vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
    end,
  },
  {
    "nvim-tree/nvim-web-devicons",
    config = function()
      require("nvim-web-devicons").setup({
        default = true
      })
    end
  }
}
