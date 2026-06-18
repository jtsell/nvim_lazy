return {
  {
    "github/copilot.vim",
    config = function()
      vim.g.copilot_no_tab_map = true
      vim.g.copilot_filetypes = {
        AvanteInput = false,
        Markdown = false,
        codecompanion = false,
      }
      vim.keymap.set("i", "<C-CR>",   'copilot#Accept("\\<CR>")', { silent = true, expr = true, replace_keycodes = false })
      vim.keymap.set("i", "<C-S-CR>", "<Plug>(copilot-accept-line)", { silent = true })
    end,
  },
}
