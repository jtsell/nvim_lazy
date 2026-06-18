return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      local actions = require("telescope.actions")
      local action_state = require("telescope.actions.state")

      local function open_selected(open_cmd)
        return function(prompt_bufnr)
          local picker = action_state.get_current_picker(prompt_bufnr)
          local selections = picker:get_multi_selection()
          selections[#selections + 1] = picker:get_selection()
          if not selections or #selections < 1 then actions.add_selection(prompt_bufnr) end
          actions.send_selected_to_qflist(prompt_bufnr)
          for _, sel in pairs(selections) do
            local line = (sel["lnum"] or 1)
            local path = (sel["filename"] or sel[1])
            vim.cmd(string.format("%s +%s %s", open_cmd, line, path))
          end
        end
      end

      require("telescope").setup({
        extensions = {
          fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
          },
        },
        pickers = {
          buffers = {
            sort_lastused = false,
            mappings = {
              i = { ["<c-d>"] = actions.delete_buffer },
              n = { ["<c-d>"] = actions.delete_buffer },
            },
          },
        },
        defaults = {
          mappings = {
            i = {
              ["<C-h>"] = "which_key",
              ["<DOWN>"] = actions.cycle_history_next,
              ["<UP>"] = actions.cycle_history_prev,
            },
          },
        },
      })

      require("telescope").load_extension("fzf")

      local builtin = require("telescope.builtin")
      local map = vim.keymap.set

      map("n", "<Leader>f:", builtin.commands, {})
      map("n", "<Leader>fF", builtin.live_grep, {})
      map("n", "<Leader>F",  builtin.live_grep, {})
      map("n", "<Leader>fM", builtin.man_pages, {})
      map("n", "<Leader>f`", builtin.marks, {})
      map("n", "<Leader>fb", function() builtin.buffers({ ignore_current_buffer = true }) end, {})
      map("n", "<Leader>fc", builtin.git_bcommits, {})
      map("n", "<Leader>ff", function() builtin.find_files({ follow = true }) end, {})
      map("n", "<Leader>fh", builtin.help_tags, {})
      map("n", "<Leader>fk", builtin.keymaps, {})
      map("n", "<Leader>fm", builtin.marks, {})
      map("n", "<Leader>ft", builtin.filetypes, {})
      map("n", "<Leader>/",  builtin.current_buffer_fuzzy_find, {})
      map("n", "<Leader>f/", builtin.current_buffer_fuzzy_find, {})
      map("n", "<Leader>fo", builtin.vim_options, {})

      -- Git
      map("n", "<Leader>fg", builtin.git_status, {})
      map("n", "<Leader>fG", builtin.git_branches, {})

      -- LSP
      map("n", "<Leader>fs", builtin.lsp_document_symbols, {})
      map("n", "<Leader>fS", builtin.lsp_dynamic_workspace_symbols, {})
      map("n", "gr", builtin.lsp_references, {})
      map("n", "gi", builtin.lsp_implementations, {})
      map("n", "gd", builtin.lsp_definitions, {})
    end,
  },
}
