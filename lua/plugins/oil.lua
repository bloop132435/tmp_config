return {
  "stevearc/oil.nvim",
  opts = {
    win_options = {
      winbar = "%!v:lua.require('oil').get_current_dir()",
    },
  },
  keys = {
    { "-", "<cmd>Oil<cr>", desc = "Open parent directory" },
  },
}
