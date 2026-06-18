vim.g.mapleader = " "
vim.g.maplocalleader = ","

vim.o.autoindent = true
vim.o.clipboard = "unnamedplus"
vim.o.cmdheight = 1
vim.o.copyindent = true
vim.o.encoding = "utf-8"
vim.o.expandtab = true
vim.o.foldenable = true
vim.o.foldlevelstart = 10
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldnestmax = 10
vim.o.hidden = true
vim.o.ignorecase = true
vim.o.incsearch = true
vim.o.mouse = "a"
vim.o.nu = true
vim.o.relativenumber = true
vim.o.shiftwidth = 2
vim.o.showcmd = true
vim.o.showmatch = true
vim.o.signcolumn = "yes"
vim.o.smartcase = true
vim.o.smartindent = true
vim.o.smarttab = true
vim.o.softtabstop = 2
vim.o.tabstop = 2
vim.o.wildmenu = true
vim.o.scrolloff = 12
vim.o.showmode = false
vim.o.conceallevel = 2

vim.wo.wrap = false

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
  callback = function()
    vim.opt.formatoptions:remove({ "r", "o" })
  end,
})
vim.opt_global.formatoptions:remove({ "r", "o" })
