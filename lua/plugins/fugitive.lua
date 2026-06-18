local function git_nosplit(command)
  vim.cmd("G " .. command)
  vim.cmd("wincmd j")
  vim.cmd("q")
end

return {
  {
    "tpope/vim-fugitive",
    dependencies = { "tpope/vim-rhubarb" },
    keys = {
      { "<Leader>gg", function() git_nosplit("") end,       desc = "Git status" },
      { "<Leader>gG", function() vim.cmd("tabnew") git_nosplit("") end, desc = "Git status (new tab)" },
      { "<Leader>gl", function() git_nosplit("log") end,    desc = "Git log" },
      { "<Leader>gs", function() git_nosplit("show") end,   desc = "Git show" },
      { "<Leader>gb", "<cmd>G blame<cr>",                   desc = "Git blame" },
      { "<Leader>gB", "<cmd>GBrowse<cr>",                   desc = "Git browse" },
      { "<Leader>gB", ":<C-u>'<,'>GBrowse<cr>", mode = "v", desc = "Git browse selection" },
    },
  },
}
