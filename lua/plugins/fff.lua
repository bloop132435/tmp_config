return {
  "dmtrKovalenko/fff.nvim",
  build = function()
    require("fff.download").download_or_build_binary()
  end,
  opts = {},
  keys = {
    { "<leader><C-p>", function() require("fff").find_files() end, desc = "Find files (fff)" },
    { "<leader><C-r>", function() require("fff").live_grep() end, desc = "Live grep (fff)" },
  },
}
