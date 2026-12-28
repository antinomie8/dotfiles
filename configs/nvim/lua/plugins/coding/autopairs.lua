local function get_node(ctx)
	local pos = { ctx.cursor.row - 1, ctx.cursor.col }
	return vim.treesitter.get_node({ bufnr = ctx.bufnr, pos = pos })
end

return {
	{
		"saghen/blink.pairs",
		event = { "InsertEnter", "CmdlineEnter" },
		dependencies = "saghen/blink.lib",
		-- download prebuilt binaries from github releases, must be on a versioned release
		-- build = function() require("blink.pairs").download():pwait(60000) end,
		-- OR build from source
		build = function() require("blink.pairs").build():pwait(60000) end,
		---@module 'blink.pairs'
		---@type blink.pairs.Config
		opts = {
			mappings = {
				-- you can call require("blink.pairs.mappings").enable()
				-- and require("blink.pairs.mappings").disable()
				-- to enable/disable mappings at runtime
				-- or disable with `vim.g.pairs = false` (global) and `vim.b.pairs = false` (per-buffer)
				-- and/or with `vim.g.blink_pairs = false` and `vim.b.blink_pairs = false`
				disabled_filetypes = {
					"snacks_picker_input",
					"grug-far",
				},
				wrap = {
					["<C-b>"] = "motion",
					["<C-S-b>"] = "motion_reverse",
					["<M-e>"] = "treesitter",
					["<M-S-e>"] = "treesitter_reverse",
					-- normal_mode = {} <- for normal mode mappings, only supports 'motion' and 'motion_reverse'
				},
				-- see the defaults:
				-- https://github.com/Saghen/blink.pairs/blob/main/lua/blink/pairs/config/mappings.lua#L52
				pairs = {
					["("] = {
						{
							")",
							open_or_close = function(ctx)
								if ctx.ts:is_language("cpp") then
									return not ctx:text_before_cursor():match("%Wall")
								elseif ctx.ts:is_language("latex") then
									return not vim.endswith(ctx:text_before_cursor(), "\\left")
								else
									return true
								end
							end,
						},
						{
							"\\(",
							"\\)",
							languages = { "latex" },
							close = false, -- Backslash starts LaTeX commands, not a closing-pair jump.
							open_or_close = function(ctx)
								return vim.endswith(ctx:text_before_cursor(), "\\(")
							end,
						},
					},
					["["] = {
						{
							"]",
							open_or_close = function(ctx)
								if vim.tbl_contains({ "bash", "zsh", "sh" }, ctx.ft) then
									-- LuaSnip if/while [[ | ]]; then snippet
									return not ctx:text_before_cursor():match("^%s*if ")
										and not ctx:text_before_cursor():match("^%s*while ")
								elseif ctx.ts:is_language("latex") then
									return not vim.endswith(ctx:text_before_cursor(), "\\left")
								else
									return true
								end
							end,
							space = function(ctx)
								return not ctx.ts:is_language("markdown")
									-- ignore markdown todo items (bullets and numbered)
									or (
										not ctx:text_before_cursor():match("^%s*[%*%-+]%s+%[%s*$")
										and not ctx:text_before_cursor():match("^%s*%d+%.%s+%[%s*$")
									)
							end,
						},
						-- { "[=[", "]=]", languages = { "lua" } },
						-- { "[==[", "]==]", languages = { "lua" } },
						-- { "[===[", "]===]", languages = { "lua" } },
					},
					["{"] = {
						{
							"}",
							open_or_close = function(ctx)
								return not ctx.ts:is_language("latex")
									or not vim.endswith(ctx:text_before_cursor(), "\\left")
							end,
						},
					},
					["*"] = {
						{
							"/*",
							"*/",
							languages = { "c", "cpp", "typst", "rust", "css", "go" },
							priority = 10,
						},
						{
							"(*",
							"*",
							languages = { "ocaml" },
							-- Reuse the closing parenthesis already inserted by the ( mapping.
							when = function(ctx)
								return ctx:is_before_cursor("(") and ctx:is_after_cursor(")")
							end,
						},
						{
							"(*",
							"*)",
							languages = { "ocaml" },
						},
						{
							"*",
							languages = { "typst" },
							when = function(ctx)
								return require("utils.treesitter").has_ancestor(
										get_node(ctx),
										{ "content", "source_file" },
										{ "code", "math", "string", "comment", "label", "formula" }
									) and -- wildcard operator in imports
									(ctx:text_before_cursor():match('^%s*#import%s*"[^"]*"%s*:') == nil)
							end,
						},
						{
							"*",
							languages = { "markdown", "markdown_inline" },
							when = function(ctx)
								local node = get_node(ctx)
								return not require("utils.treesitter").has_ancestor(node,
									{ "latex_block", "code_span", "fenced_code_block", "ERROR" })
							end,
						},
						{
							"**",
							"**",
							when = function(ctx)
								return vim.endswith(ctx:text_before_cursor(), "*")
									and not require("utils.treesitter").has_ancestor(get_node(ctx),
										{ "latex_block", "code_span", "fenced_code_block", "ERROR" })
							end,
							languages = { "markdown", "markdown_inline" },
						},
					},
					["_"] = {
						{
							"_",
							languages = { "typst" },
							when = function(ctx)
								return require("utils.treesitter").has_ancestor(
									get_node(ctx),
									{ "content", "source_file" },
									{ "code", "math", "string", "comment", "label", "formula" }
								)
							end,
						},
					},
					["$"] = {
						{
							"$",
							"$",
							languages = { "typst" },
							open_or_close = function(ctx)
								local node = get_node(ctx)
								return require("utils.treesitter").has_ancestor(
									node,
									{ "content", "source_file", "code" },
									{ "string", "comment", "label", "formula" }
								)
							end,
						},
						{
							"$",
							"$",
							priority = 10,
							languages = { "markdown", "markdown_inline", "plaintex", "latex" },
							when = function(ctx)
								return ctx.ts.lang ~= "latex" or ctx.ft == "markdown"
							end,
						},
						{
							"\\(",
							"\\)",
							languages = { "latex" },
							close = false,
							when = function(ctx)
								return ctx.ft ~= "markdown"
							end,
							open_or_close = function(ctx)
								return not vim.endswith(ctx:text_before_cursor(), "\\")
							end,
						},
						{
							"$$",
							"$$",
							languages = { "markdown", "markdown_inline", "plaintex" },
							open_or_close = function(ctx)
								return vim.endswith(ctx:text_before_cursor(), "$")
							end,
						},
					},
					["£"] = {
						{
							"\\[",
							"\\]",
							languages = { "latex" },
							close = false,
							open_or_close = function(ctx)
								return not vim.endswith(ctx:text_before_cursor(), "\\")
							end,
						},
					},
					["~"] = {
						{
							"~~",
							"~~",
							open_or_close = function(ctx)
								return vim.endswith(ctx:text_before_cursor(), "~")
							end,
							languages = { "markdown", "markdown_inline" },
						},
					},
					["<"] = {
						{ "<", ">", when = function(ctx) return ctx.ts:whitelist("angle").matches end, languages = { "rust" } },
						{
							">",
							languages = { "cpp" },
							when = function(ctx)
								-- pair for e.g. templates, but not for << and >> operators
								-- e.g. 'std::cout <|', should not pair but 'std::vector<|>' should
								return ctx:text_before_cursor():match("%a$")
							end,
							backspace = function(ctx)
								return vim.endswith(ctx:text_before_cursor(), "<")
									and vim.startswith(ctx:text_after_cursor(), ">")
							end,
						},
					},
					-- [">"] = {
					-- 	{
					-- 		"<Cmd> ",
					-- 		"<CR>",
					-- 		when = function(ctx)
					-- 			local node = get_node(ctx)
					-- 			return require("utils.treesitter").has_ancestor(node, { "string" })
					-- 		end,
					-- 		languages = { "lua" },
					-- 	},
					-- },
				},
			},
			highlights = {
				enabled = false,
			},
		},
	},
	{
		"windwp/nvim-ts-autotag",
		ft = {
			"astro",
			"glimmer",
			"handlebars",
			"html",
			"javascript",
			"jsx",
			"liquid",
			"markdown",
			"php",
			"rescript",
			"svelte",
			"tsx",
			"twig",
			"typescript",
			"vue",
			"xml",
		},
		opts = {},
	},
}
