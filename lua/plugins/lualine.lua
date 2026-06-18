return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local theme = require("lualine.themes.solarized")
      for mode_name, mode in pairs(theme) do
        for _, section in pairs(mode) do
          section.bg = "none"
          section.fg = mode_name == "inactive" and "#586e75" or "#839496"
        end
      end

      require("lualine").setup({
        options = {
          component_separators = { left = "", right = "" },
          section_separators  = { left = "", right = "" },
          theme = theme,
          globalstatus = true,
          always_show_tabline = false,
          disabled_filetypes = {
            winbar = { "fugitive", "terminal" },
          },
        },
        sections = {
          lualine_a = { { "mode", fmt = string.lower } },
          lualine_b = { "FugitiveHead" },
          lualine_c = {},
          lualine_x = {},
          lualine_y = { "filetype" },
          lualine_z = {},
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = { { "filename", file_status = true, newfile_status = true } },
          lualine_x = { "location" },
          lualine_y = {},
          lualine_z = {},
        },
        winbar = {
          lualine_c = {
            {
              function()
                if vim.bo.filetype == "neo-tree" then
                  return vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
                end
                return vim.fn.expand("%:.")
              end,
              color = "lualine_a_normal",
            },
          },
        },
        inactive_winbar = {
          lualine_c = {
            {
              function()
                if vim.bo.filetype == "neo-tree" then
                  return vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
                end
                return vim.fn.expand("%:.")
              end,
            },
          },
        },
        tabline = {
          lualine_a = { { "tabs", mode = 2, max_length = vim.o.columns / 2 } },
          lualine_b = {},
          lualine_c = {},
          lualine_y = {},
          lualine_z = {},
        },
        extensions = { "fugitive", "neo-tree" },
      })

      local hl = vim.api.nvim_set_hl
      hl(0, "StatusLine",   { fg = "#839496", bg = "none" })
      hl(0, "StatusLineNC", { fg = "#586e75", bg = "none" })
      hl(0, "WinBar",       { fg = "#839496", bg = "none" })
      hl(0, "WinBarNC",     { fg = "#586e75", bg = "none" })
      hl(0, "TabLine",      { fg = "#586e75", bg = "none" })
      hl(0, "TabLineSel",   { fg = "#839496", bg = "none" })
      hl(0, "TabLineFill",  { bg = "none" })
    end,
  },
  {
    "j-hui/fidget.nvim",
    config = function()
      require("fidget").setup({})
    end,
  },
}
