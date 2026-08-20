return {
  "folke/trouble.nvim",
  cmd = "Trouble",
  opts = {
    keys = {
      ["<bs>"] = "fold_toggle",
    },
    modes = {
      symbols = {
        win = {
          wo = {
            wrap = true,
          },
        },
      },
    },
  },
  config = function(_, opts)
    require("trouble").setup(opts)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "trouble",
      callback = function(args)
        local closed = false
        vim.api.nvim_buf_attach(args.buf, false, {
          on_lines = function()
            if closed then
              return true -- detach
            end
            closed = true
            vim.schedule(function()
              require("trouble").fold_close_all()
            end)
            return true -- detach after first content write
          end,
        })
      end,
    })
  end,
  keys = {
    { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (workspace)" },
    { "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Diagnostics (buffer)" },
    { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
    { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Location list" },
    { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols" },
    {
      "<leader>xr",
      function()
        vim.lsp.buf.references(nil, {
          on_list = function(options)
            vim.fn.setqflist({}, " ", options)
            require("trouble").open("qflist")
          end,
        })
      end,
      desc = "References -> quickfix",
    },
  },
}
