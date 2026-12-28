return {
	"yousefakbar/notmuch.nvim",
	cmd = { "Notmuch", "NmSearch", "Inbox", "ComposeMail" },
	opts = {
		thread_auto_expand = function(msgs)
			return #msgs == 1 and "first" or "none"
		end,
		sync = {
			sync_mode = "buffer", -- "buffer", "background" or "terminal"
		},
		keymaps = {
			sendmail = "<C-g><C-g>",
		},
	},
}
