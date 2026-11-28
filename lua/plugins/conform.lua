require("conform").setup({
	formatters = {
		odinfmt = {
			command = "odinfmt",
			args = { "-stdin" },
			stdin = true
		}
	},
	formatters_by_ft = {
		csharp = { "csharpier" },
		odin = { "odinfmt" }
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback"
	}
})
