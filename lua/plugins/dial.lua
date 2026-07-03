return {
  "monaqa/dial.nvim",
  keys = {
    { "<C-a>", mode = "n" },
    { "<C-x>", mode = "n" },
    { "<C-a>", mode = "v" },
    { "<C-x>", mode = "v" },
    { "g<C-a>", mode = "v" },
    { "g<C-x>", mode = "v" },
  },
  config = function()
    local augend = require("dial.augend")
    require("dial.config").augends:register_group({
      default = {
        augend.integer.alias.decimal,
        augend.integer.alias.hex,
        augend.date.alias["%Y-%m-%d"],
        augend.constant.alias.bool,
        augend.semver.alias.semver,
      },
    })

    local map = require("dial.map")
    vim.keymap.set("n", "<C-a>", map.inc_normal, { desc = "Increment" })
    vim.keymap.set("n", "<C-x>", map.dec_normal, { desc = "Decrement" })
    vim.keymap.set("v", "<C-a>", map.inc_visual, { desc = "Increment" })
    vim.keymap.set("v", "<C-x>", map.dec_visual, { desc = "Decrement" })
    vim.keymap.set("v", "g<C-a>", map.inc_gvisual, { desc = "Increment (gvisual)" })
    vim.keymap.set("v", "g<C-x>", map.dec_gvisual, { desc = "Decrement (gvisual)" })
  end,
}
