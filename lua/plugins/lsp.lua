return {
  {
    "neovim/nvim-lspconfig",
    dependencies = { "saghen/blink.cmp" },
    config = function()
      -- Global capabilities for all servers
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      -- Global keymaps set on every LSP attach
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local map = vim.keymap.set
          local opts = { noremap = true, silent = true, buffer = ev.buf }
          map("n", "K",          vim.lsp.buf.hover,           opts)
          map("n", "<C-k>",      vim.lsp.buf.signature_help,  opts)
          map("n", "<leader>k",  vim.lsp.buf.code_action,     opts)
          map("n", "<leader>d",  vim.lsp.buf.type_definition, opts)
          map("n", "<leader>rn", vim.lsp.buf.rename,          opts)
          -- gd/gr/gi go through telescope (plugins/telescope.lua)
          map("n", "gD", "<cmd>tab split | lua vim.lsp.buf.definition()<CR>", opts)
        end,
      })

      vim.diagnostic.config({
        virtual_text = true,
        update_in_insert = false,
        underline = true,
        severity_sort = true,
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN]  = "",
            [vim.diagnostic.severity.INFO]  = "",
            [vim.diagnostic.severity.HINT]  = "",
          },
        },
        float = {
          focusable = false,
          style = "minimal",
          border = "rounded",
          source = "never",
        },
      })

      -- TypeScript / JavaScript
      vim.lsp.config("ts_ls", {
        filetypes = {
          "javascript", "javascriptreact", "javascript.jsx",
          "typescript", "typescriptreact", "typescript.tsx",
        },
        on_attach = function(client, _)
          client.server_capabilities.documentFormattingProvider = false
        end,
      })
      vim.lsp.enable("ts_ls")
    end,
  },
}
