
local M = {}

M.ns = vim.api.nvim_create_namespace("mark_highlight")

-- Default highlight for mark lines
vim.api.nvim_set_hl(0, "MarkHighlight", { bg = "#3c3836" })

-- Keep extmarks per buffer
M.active = {}

-- Highlight all marks in a buffer
local function refresh(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  -- clear old highlights
  vim.api.nvim_buf_clear_namespace(bufnr, M.ns, 0, -1)
  M.active[bufnr] = {}

  -- iterate lowercase and uppercase marks
  for _, m in ipairs({"a","b","c","A","B","C"}) do
    local pos = vim.api.nvim_buf_get_mark(bufnr, m)
    local line = pos[1]
    if line > 0 then
      local id = vim.api.nvim_buf_set_extmark(bufnr, M.ns, line - 1, 0, {
        end_line = line,
        hl_group = "MarkHighlight",
        hl_eol = true,
      })
      table.insert(M.active[bufnr], { mark = m, id = id, line = line - 1 })
    end
  end
end

-- Refresh when marks change or on buffer enter
function M.setup()
  vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold" }, {
    callback = function(args)
      refresh(args.buf)
    end,
  })
end

return M

