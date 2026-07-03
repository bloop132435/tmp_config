local recency = {}
local counter = 0

local function sort_by_recency(a, b)
  return (recency[a.id] or 0) > (recency[b.id] or 0)
end

local MAX_NAME_LEN = 14

local function truncate_keep_ext(buf)
  local name = buf.name
  if #name <= MAX_NAME_LEN then
    return name
  end
  local stem, ext = name:match("^(.*)(%.[^.]+)$")
  if not stem then
    return name:sub(1, MAX_NAME_LEN - 1) .. "…"
  end
  local budget = MAX_NAME_LEN - #ext - 1
  if budget < 1 then
    return name:sub(1, MAX_NAME_LEN - 1) .. "…"
  end
  return stem:sub(1, budget) .. "…" .. ext
end

return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      numbers = "ordinal",
      sort_by = sort_by_recency,
      tab_size = 12,
      max_name_length = 100,
      name_formatter = truncate_keep_ext,
      show_buffer_icons = false,
      show_buffer_close_icons = false,
      show_close_icon = false,
      separator_style = "thin",
      diagnostics = false,
    },
  },
  config = function(_, opts)
    require("bufferline").setup(opts)
    for i = 1, 9 do
      vim.keymap.set("n", "<leader>" .. i, function()
        require("bufferline").go_to(i, true)
      end, { desc = "Go to buffer " .. i })
    end


    vim.api.nvim_create_autocmd("BufEnter", {
      callback = function(args)
        counter = counter + 1
        recency[args.buf] = counter
        require("bufferline").sort_by(sort_by_recency)
      end,
    })
  end,
}
