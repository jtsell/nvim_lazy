return {
  {
    "maxmx03/solarized.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("solarized").setup({
        transparent = { enabled = true },
        styles = {
          comments   = { italic = true },
          functions  = { italic = true },
          keywords   = { bold = true },
          constants  = { bold = true },
          types      = { italic = true, bold = true },
          parameters = {},
          strings    = {},
          variables  = {},
        },
      })
      vim.o.background = "dark"
      vim.cmd.colorscheme("solarized")
      -- Restore opaque background for floating windows (hover, diagnostics, etc.)
      -- Global transparency makes NormalFloat transparent, which is unreadable.
      vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#073642" })
      vim.api.nvim_set_hl(0, "FloatBorder", { bg = "#073642" })
    end,
  },
}
