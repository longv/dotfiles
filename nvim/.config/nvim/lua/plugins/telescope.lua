return {
  "nvim-telescope/telescope.nvim",
  keys = {
    -- Fugitive owns status and commit. Keep Telescope for log and stash.
    { "<leader>gs", false },
    { "<leader>gc", false },
    {
      "<leader>fa",
      LazyVim.pick("files", { hidden = true, no_ignore = true }),
      desc = "Find All Files (including ignored)",
    },
  },
}
