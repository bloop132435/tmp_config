return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    triggers = {
      { "<leader>", mode = { "n", "v" } },
    },
    spec = {
      { "<leader>x", group = "Diagnostics/Trouble" },
      { "<leader>f", group = "Find" },
    },
  },
}
