local function has_dotnet_solution()
	local cwd = vim.fn.getcwd()

	return #vim.fn.globpath(cwd, "*.sln", false, true) > 0
		or #vim.fn.globpath(cwd, "*.slnx", false, true) > 0
end


require("neo-tree").setup({
	sources = {
		"filesystem",
		"buffers",
		"git_status",
		"dotnet-tree"
	},
	source_selector = {
		winbar = true,
		sources = {
			{ source = "filesystem",  display_files = "Files" },
			{ source = "dotnet-tree", display_name = ".NET" },
		}
	},
	default_source = has_dotnet_solution()
		and "dotnet-tree" or "filesystem",
	window = {
		position = "left",
		width = 30,
		auto_expand_width = false,
	},
	["dotnet-tree"] = {
		window = {
			position = "left",
			width = 30,
			auto_expand_width = false,
		}
	}
})
