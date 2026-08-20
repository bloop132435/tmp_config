return {
  "mrjones2014/smart-splits.nvim",
  keys = {
    { "<M-h>", function() require("smart-splits").resize_left() end, desc = "Resize split left" },
    { "<M-j>", function() require("smart-splits").resize_down() end, desc = "Resize split down" },
    { "<M-k>", function() require("smart-splits").resize_up() end, desc = "Resize split up" },
    { "<M-l>", function() require("smart-splits").resize_right() end, desc = "Resize split right" },
    {
      "<C-e>",
      function()
        local ss = require("smart-splits")
        local map = {
          h = ss.resize_left,
          j = ss.resize_down,
          k = ss.resize_up,
          l = ss.resize_right,
          H = ss.move_cursor_left,
          J = ss.move_cursor_down,
          K = ss.move_cursor_up,
          L = ss.move_cursor_right,
        }
        vim.notify("resize mode: hjkl resize, HJKL move window, <CR> to quit")
        while true do
          local ok, ch = pcall(vim.fn.getcharstr)
          if not ok then break end -- <C-c>
          if ch == "\r" or ch == "\n" then break end -- Enter quits
          local fn = map[ch]
          if not fn then goto continue end -- everything else = nop
          fn()
          if vim.api.nvim__redraw then
            vim.api.nvim__redraw({ cursor = true, flush = true })
          else
            vim.cmd("redraw!")
          end
          ::continue::
        end
        if vim.api.nvim__redraw then
          vim.api.nvim__redraw({ cursor = true, flush = true })
        else
          vim.cmd("redraw!")
        end
        vim.notify("resize mode off")
      end,
      desc = "Resize mode",
    },
  },
  opts = {
    default_amount = 3,
  },
}
