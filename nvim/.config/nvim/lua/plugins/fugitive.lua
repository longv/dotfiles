return {
  "tpope/vim-fugitive",
  cmd = { "Git", "Gvdiffsplit", "Gdiffsplit", "Gread", "Gwrite", "Gclog", "Gedit" },
  keys = {
    { "<leader>gs", "<cmd>Git<cr>", desc = "Git Status" },
    { "<leader>gc", "<cmd>Git commit<cr>", desc = "Git Commit" },
  },
}
