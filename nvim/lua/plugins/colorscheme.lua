return {
  {
    "Alvarad0/vesper.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("vesper")
      --vim.api.nvim_set_hl(0, "Normal", { bg = "#000000" })
      --vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#000000" })
      --vim.api.nvim_set_hl(0, "SignColumn", { bg = "#000000" })
      --vim.api.nvim_set_hl(0, "MsgArea", { bg = "#000000" })
    end,
  },
}
