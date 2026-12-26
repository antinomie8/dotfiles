local function term_tab_bar(style)
	if vim.env.KITTY_PID then
		if style then
			vim.system({ "kitten", "@", "load-config",
				"--override", "tab_bar_style=" .. style })
		else
			vim.system({ "kitten", "@", "load-config",
				"--ignore-overrides",
			}, function()
				-- force kitty to recompute layout
				vim.system({ "kitten", "@", "set-font-size", "--", "-1" })
				vim.system({ "kitten", "@", "set-font-size", "--", "+1" })
			end)
		end
	end
end

-- Zen mode
vim.api.nvim_create_user_command("Zen", function()
	if not vim.g.zen_mode then
		vim.opt.laststatus, vim.opt.showtabline = 0, 0
		vim.wo.number, vim.wo.relativenumber = false, false
		vim.wo.signcolumn = "no"
		vim.wo.winbar = nil
		term_tab_bar("hidden")
	else
		vim.opt.laststatus, vim.opt.showtabline = 3, 2
		vim.wo.number, vim.wo.relativenumber = true, true
		vim.wo.signcolumn = "yes"
		vim.wo.winbar = "%{%v:lua.dropbar()%}"
		term_tab_bar()
	end
	vim.g.zen_mode = not vim.g.zen_mode
end, {})
