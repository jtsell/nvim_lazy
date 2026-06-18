return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup({
        close_if_last_window = true,
        window = {
          width = 35,
          mappings = {
            ["P"] = { "toggle_preview", config = { use_float = true } },
          },
        },
        filesystem = {
          follow_current_file = { enabled = true },
          hijack_netrw_behavior = "open_current",
          use_libuv_file_watcher = true,
          filtered_items = {
            visible = false,
            hide_gitignored = true,
          },
        },
        default_component_configs = {
          git_status = {
            symbols = {
              added     = "",
              modified  = "",
              deleted   = "✖",
              renamed   = "󰁕",
              untracked = "",
              ignored   = "",
              unstaged  = "󰄱",
              staged    = "",
              conflict  = "",
            },
          },
        },
      })

      local map = vim.keymap.set
      map("n", "<leader>e", "<cmd>Neotree toggle<cr>",  { desc = "Toggle Neo-tree" })
      map("n", "<leader>E", "<cmd>Neotree reveal<cr>",  { desc = "Reveal file in Neo-tree" })
    end,
  },
}
