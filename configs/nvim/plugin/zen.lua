local function term_tab_bar(style)
	if vim.env.KITTY_PID then
		vim.system({
			"kitten", "@", "kitten",
			"--match", "id:" .. vim.env.KITTY_WINDOW_ID,
			"scripts/toggle_tabbar.py",
			style,
		})
	end
end

-- Zen mode
vim.api.nvim_create_user_command("Zen", function()
	if not vim.g.zen_mode then
		vim.opt.laststatus, vim.opt.showtabline = 0, 0
		vim.wo.number, vim.wo.relativenumber = false, false
		vim.wo.signcolumn = "no"
		vim.wo.winbar = nil
		term_tab_bar("hide")
	else
		vim.opt.laststatus, vim.opt.showtabline = 3, 2
		vim.wo.number, vim.wo.relativenumber = true, true
		vim.wo.signcolumn = "yes"
		vim.wo.winbar = "%{%v:lua.dropbar()%}"
		term_tab_bar("show")
	end
	vim.g.zen_mode = not vim.g.zen_mode
end, {})
