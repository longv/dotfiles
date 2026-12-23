return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      -- Keep the current row aligned while reading. Insert mode shows the source.
      anti_conceal = { disabled_modes = { "n" } },
      win_options = { concealcursor = { rendered = "n" } },
      pipe_table = { cell = "trimmed" },
    },
  },
  {
    "iamcco/markdown-preview.nvim",
    init = function()
      vim.g.mkdp_theme = "dark"
    end,
  },
}
