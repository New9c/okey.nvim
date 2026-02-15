local M = {}

local buf, win

function M.toggle()
	if win and vim.api.nvim_win_is_valid(win) then
		vim.api.nvim_win_close(win, true)
		win = nil
		return
	end

	buf = vim.api.nvim_create_buf(false, true)

	local width = 30
	local height = 2
	local ui = vim.api.nvim_list_uis()[1]

	local opts = {
		relative = "editor",
		width = width,
		height = height,
		col = ui.width - width - 2,
		row = ui.height - height - 3,
		style = "minimal",
		border = "rounded",
		focusable = false,
		title = "OuO",
		title_pos = "center",
	}

	win = vim.api.nvim_open_win(buf, false, opts)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "Hi!", "Eat food." })
end

function M.setup(opts)
	vim.api.nvim_create_user_command("OkeyShow", M.toggle, {})
end

return M
