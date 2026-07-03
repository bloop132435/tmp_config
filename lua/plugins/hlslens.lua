return {
  "kevinhwang91/nvim-hlslens",
  keys = {
    { "n", "<cmd>execute('normal! ' . v:count1 . 'n')<cr><cmd>lua require('hlslens').start()<cr>", desc = "Next search match" },
    { "N", "<cmd>execute('normal! ' . v:count1 . 'N')<cr><cmd>lua require('hlslens').start()<cr>", desc = "Prev search match" },
  },
  config = function()
    require("hlslens").setup()
  end,
}
