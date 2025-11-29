-- quickmark.lua
-- A simple Neovim plugin for marking and jumping between highlighted lines.

local M = {}

-- Namespace for extmarks
M.ns = vim.api.nvim_create_namespace("quickmark")

-- Default highlight group
local default_hl = "QuickMarkHighlight"

-- Create the highlight group if not exists
vim.api.nvim_set_hl(0, default_hl, { bg = "#444444" })

-- Table to store extmarks by buffer
M.marks = {}

-- Toggle mark on the current line
function M.toggle_mark(color)
	print("hello from toggle")
	local bufnr = vim.api.nvim_get_current_buf()
	local line = vim.api.nvim_win_get_cursor(0)[1] - 1 -- 0-indexed
	local hl_group = default_hl

	if color then
		hl_group = "QuickMarkHighlight_" .. color
		pcall(vim.api.nvim_set_hl, 0, hl_group, { bg = color })
	end

	M.marks[bufnr] = M.marks[bufnr] or {}

	-- Check if line is already marked
	for i, mark in ipairs(M.marks[bufnr]) do
		if mark.line == line then
			vim.api.nvim_buf_del_extmark(bufnr, M.ns, mark.id)
			table.remove(M.marks[bufnr], i)
			return
		end
	end

	-- Add new mark
	local id = vim.api.nvim_buf_set_extmark(bufnr, M.ns, line, 0, {
		hl_group = hl_group,
		end_line = line + 1,
		hl_eol = true,
	})
	table.insert(M.marks[bufnr], { id = id, line = line })
end

-- Jump to next mark
function M.next_mark()
	local bufnr = vim.api.nvim_get_current_buf()
	local marks = M.marks[bufnr] or {}
	if #marks == 0 then return end

	local cur_line = vim.api.nvim_win_get_cursor(0)[1] - 1
	table.sort(marks, function(a, b) return a.line < b.line end)

	for _, mark in ipairs(marks) do
		if mark.line > cur_line then
			vim.api.nvim_win_set_cursor(0, { mark.line + 1, 0 })
			return
		end
	end
	-- Wrap around
	vim.api.nvim_win_set_cursor(0, { marks[1].line + 1, 0 })
end

-- Jump to previous mark
function M.prev_mark()
	local bufnr = vim.api.nvim_get_current_buf()
	local marks = M.marks[bufnr] or {}
	if #marks == 0 then return end

	local cur_line = vim.api.nvim_win_get_cursor(0)[1] - 1
	table.sort(marks, function(a, b) return a.line < b.line end)

	for i = #marks, 1, -1 do
		if marks[i].line < cur_line then
			vim.api.nvim_win_set_cursor(0, { marks[i].line + 1, 0 })
			return
		end
	end
	-- Wrap around
	vim.api.nvim_win_set_cursor(0, { marks[#marks].line + 1, 0 })
end

-- Setup function for keymaps
function M.setup()
	print("loaded!")
	vim.keymap.set("n", "<C-m>", M.toggle_mark, { desc = "Toggle quick mark" })
	vim.keymap.set("n", "]m", M.next_mark, { desc = "Next quick mark" })
	vim.keymap.set("n", "[m", M.prev_mark, { desc = "Prev quick mark" })
end

return M

