return {
  "jake-stewart/multicursor.nvim",
  branch = "main",
  config = function()
    local mc = require("multicursor-nvim")
    mc.setup()

    local set = vim.keymap.set

    set({ "n", "v" }, "<C-j>", function()
      mc.matchAddCursor(1)
    end, { desc = "Add cursor at next match" })

    set({ "n", "v" }, "<C-k>", function()
      mc.matchAddCursor(-1)
    end, { desc = "Add cursor at prev match" })

    set({ "n", "v" }, "<leader>ma", function()
      mc.matchAllAddCursors()
    end, { desc = "Add cursor at all matches" })

    set({ "n", "v" }, "<Down>", function()
      mc.skipCursor(1)
    end, { desc = "Skip next match" })

    set({ "n", "v" }, "<Up>", function()
      mc.skipCursor(-1)
    end, { desc = "Skip prev match" })

    set("n", "<esc>", function()
      if mc.hasCursors() then
        mc.clearCursors()
      else
        vim.cmd("noh")
      end
    end, { desc = "Clear cursors / search highlight" })
  end,
}
