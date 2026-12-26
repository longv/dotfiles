return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewFocusFiles", "DiffviewToggleFiles" },
  keys = {
    {
      "<leader>gd",
      ":DiffviewOpen ",
      desc = "Git: Diff View (optional ref)",
    },
    {
      "<leader>gD",
      function()
        local actions = require("telescope.actions")
        local state = require("telescope.actions.state")
        require("telescope.builtin").git_branches({
          prompt_title = "Diff Working Tree Against Branch",
          cwd = LazyVim.root.git(),
          attach_mappings = function(bufnr, map)
            -- Disable branch management shortcuts in this comparison picker.
            for _, key in ipairs({ "<C-t>", "<C-r>", "<C-a>", "<C-s>", "<C-d>", "<C-y>" }) do
              map({ "i", "n" }, key, function() end)
            end
            actions.select_default:replace(function()
              local entry = state.get_selected_entry()
              if entry then
                actions.close(bufnr)
                require("diffview").open({ entry.refname })
              end
            end)
            return true
          end,
        })
      end,
      desc = "Git: Diff Against Branch",
    },
    {
      "<leader>gq",
      "<cmd>DiffviewClose<cr>",
      desc = "Git: Close Diff View",
    },
  },
}
