return {
  "RRethy/vim-illuminate",
  config = function()
    require("illuminate").configure({
      providers = { "regex" },
    })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "*",
      callback = function(args)
        vim.keymap.set("n", "]]", function()
          require("illuminate").goto_next_reference(true)
        end, { buffer = args.buf, desc = "Next reference" })
        vim.keymap.set("n", "[[", function()
          require("illuminate").goto_prev_reference(true)
        end, { buffer = args.buf, desc = "Previous reference" })
      end,
    })
  end,
}
