return {
  "nvim-lualine/lualine.nvim",
  config = function()
    require("lualine").setup({
      options = {
        theme = "dracula",
      },
      sections = {
        lualine_x = {
          {
            function()
              local reg = vim.fn.reg_recording()
              if reg ~= "" then
                return "recording @" .. reg
              end
              return ""
            end,
            color = { fg = "#ff9500" },
          },
          "encoding",
          "fileformat",
          "filetype",
        },
      },
    })

    vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
      callback = function()
        require("lualine").refresh()
      end,
    })
  end,
}
