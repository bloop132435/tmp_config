vim.g.mapleader = " "

local o = vim.opt
o.number = true
o.relativenumber = true
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.smartindent = true
o.termguicolors = true
o.signcolumn = "number"
o.cmdheight = 0
o.ignorecase = true
o.smartcase = true
o.splitright = true
o.splitbelow = true
o.scrolloff = 8
o.updatetime = 250
o.undofile = true
o.autoread = true
o.wrap = false
o.confirm = true
o.laststatus = 3
o.winborder = "rounded"
o.inccommand = "split"
o.diffopt:append("linematch:60")
o.pumheight = 10
o.grepprg = "rg --vimgrep"

vim.api.nvim_create_autocmd({ "FocusGained", "CursorHold", "BufEnter" }, {
  command = "checktime",
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
  callback = function()
    vim.notify(
      string.format("%s reloaded from disk (external change) at %s", vim.fn.expand("<afile>"), os.date("%H:%M:%S")),
      vim.log.levels.WARN
    )
  end,
})

if vim.fn.executable("win32yank.exe") == 1 then
  vim.g.clipboard = {
    name = "win32yank",
    copy = {
      ["+"] = "win32yank.exe -i --crlf",
      ["*"] = "win32yank.exe -i --crlf",
    },
    paste = {
      ["+"] = "win32yank.exe -o --lf",
      ["*"] = "win32yank.exe -o --lf",
    },
    cache_enabled = 0,
  }
end

vim.keymap.set({ "n", "v" }, "<leader><leader>y", '"+y', { desc = "Yank to system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader><leader>p", '"+p', { desc = "Paste from system clipboard" })

vim.keymap.set("n", ";", "<C-w>", { desc = "Window command prefix" })
vim.keymap.set("n", "U", "<C-r>", { desc = "Redo" })
vim.keymap.set("n", "<leader><leader>a", "GVgg", { desc = "Select All" })
vim.keymap.set("n", "<C-t>", "<cmd>terminal<cr>", { desc = "Open terminal in current window" })
vim.keymap.set("n", "<C-[>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function()
    local cursor = vim.api.nvim_win_get_cursor(0)
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.api.nvim_win_set_cursor(0, cursor)
  end,
})
