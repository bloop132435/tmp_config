return {
  "ibhagwan/fzf-lua",
  config = function()
    local fzf = require("fzf-lua")
    local actions = require("fzf-lua.actions")
    fzf.setup({
      winopts = {
        fullscreen = true,
        preview = {
          layout = "horizontal",
          horizontal = "right:50%",
        },
      },
      actions = {
        files = {
          ["default"] = actions.file_edit,
          ["ctrl-s"] = actions.file_split,
          ["ctrl-v"] = actions.file_vsplit,
          ["ctrl-t"] = actions.file_tabedit,
        },
      },
      buffers = {
        fzf_opts = {
          ["--header-lines"] = "0",
        },
      },
    })

    fzf.register_ui_select()

    vim.keymap.set("n", "<C-p>", fzf.files, { desc = "Find files" })
    vim.keymap.set("n", "<C-f>", fzf.blines, { desc = "Search current buffer lines" })
    vim.keymap.set("n", "<leader><C-f>", fzf.grep_curbuf, { desc = "Grep current buffer (rg)" })
    vim.keymap.set("n", "<C-r>", fzf.live_grep, { desc = "Grep all files" })
    vim.keymap.set("n", "<C-b>", fzf.buffers, { desc = "Open buffers" })
    vim.keymap.set("n", "<leader>fd", fzf.diagnostics_document, { desc = "Diagnostics (buffer)" })
    vim.keymap.set("n", "<leader>fw", fzf.diagnostics_workspace, { desc = "Diagnostics (workspace)" })
    vim.keymap.set("n", "<leader>fb", fzf.lines, { desc = "Search open buffer lines" })
  end,
}
