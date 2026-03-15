require("blink.cmp").setup({
	keymap = {
		preset = "default",
		["<C-k>"] = { "select_prev", "fallback" },
		["<C-x>"] = { "show" },
		["<C-s>"] = { "show_signature" },
		["<C-j>"] = { "select_next", "fallback" },
		["<Tab>"] = { "select_and_accept", "fallback" },
		["<C-e>"] = { "show", "fallback" },
	}
})
