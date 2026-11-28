local dap = require("dap")
local dapui = require("dapui")

dap.adapters.coreClr = {
	type = "executable",
	command = "netcoredbg",
	args = { "--interpreter=vscode" }
}
dap.configurations.cs = {
	type = "coreClr",
	name = "launch - netcoredbg",
	request = "launch",
	program = function()
		return vim.fn.input("Path to dll", vim.fn.getcwd() .. "/bin/Debug/", "file")
	end,
}

dap.listeners.before.attach.dapui_config = function()
	vim.schedule(function()
		vim.cmd("wincmd p")
		dapui.open()
	end)
end

dap.listeners.before.launch.dapui_config = function()
	vim.schedule(function()
		vim.cmd("wincmd p")
		dapui.open()
	end)
end

dap.listeners.before.event_terminated.dapui_config = function()
	dapui.close()
end

dap.listeners.before.event_exited.dapui_config = function()
	dapui.close()
end

dapui.setup({
	layouts = {
		{
			elements = {
				"scopes",
				"breakpoints",
				"stacks",
				"watches",
			},
			size = 40,
			position = "right",
		},
		{
			elements = {
				"repl",
				"console",
			},
			size = 10,
			position = "bottom",
		},
	},
})

vim.keymap.set("n", "<leader>b", function()
	dap.toggle_breakpoint()
end)

vim.cmd("hi DapBreakpointColor guifg=#ff0000")
vim.fn.sign_define("DapBreakpoint",
	{
		text = "B",
		texthl = "DapBreakpointColor",
		linehl = "",
		numhl = ""
	})
