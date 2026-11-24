return {

	{
		"jay-babu/mason-nvim-dap.nvim",
		opts = {
			ensure_installed = {},
			automatic_installation = false,
		},
		dependencies = { "mfussenegger/nvim-dap", "williamboman/mason.nvim", "nvim-neotest/nvim-nio" },
		config = function()
			local function exepath(bin)
				local path = vim.fn.exepath(bin)
				return path ~= "" and path or nil
			end

			local python = exepath("python3") or exepath("python")
			local gdb = exepath("gdb")
			local codelldb = exepath("codelldb")
			local open_debug_ad7 = vim.fn.stdpath("data") .. "/mason/bin/OpenDebugAD7"
			local has_open_debug_ad7 = vim.uv.fs_stat(open_debug_ad7) ~= nil

			local dap = require("dap")
			if python then
				dap.configurations.python = {
					{
						type = "python",
						request = "launch",
						name = "Launch file",
						program = "${file}",
						pythonPath = function()
							return python
						end,
					},
				}

				dap.adapters.python = {
					type = "executable",
					command = python,
					args = { "-m", "debugpy.adapter" },
				}
			end

			if has_open_debug_ad7 then
				dap.adapters.cppdbg = {
					id = "cppdbg",
					type = "executable",
					command = open_debug_ad7,
				}

				dap.configurations.cpp = {
					{
						name = "Launch file",
						type = "cppdbg",
						request = "launch",
						program = function()
							return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
						end,
						cwd = "${workspaceFolder}",
						stopAtEntry = true,
					},
				}

				if gdb then
					table.insert(dap.configurations.cpp, {
						name = "Attach to gdbserver :1234",
						type = "cppdbg",
						request = "launch",
						MIMode = "gdb",
						miDebuggerServerAddress = "localhost:1234",
						miDebuggerPath = gdb,
						cwd = "${workspaceFolder}",
						program = function()
							return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
						end,
					})
				end
			end

			if codelldb then
				dap.adapters.codelldb = {
					type = "server",
					port = "${port}",
					executable = {
						command = codelldb,
						args = { "--port", "${port}" },
					},
				}

				dap.configurations.rust = {
					{
						name = "Rust debug",
						type = "codelldb",
						request = "launch",
						program = function()
							return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
						end,
						cwd = "${workspaceFolder}",
						stopOnEntry = true,
					},
				}
			end

			if dap.configurations.cpp then
				dap.configurations.c = dap.configurations.cpp
			end
			vim.keymap.set("n", "<leader>db", function()
				require("dap").toggle_breakpoint()
			end, { desc = "Toggle Breakpoint" })
			vim.keymap.set("n", "<leader>dc", function()
				require("dap").continue()
			end, { desc = "Continue" })
			vim.keymap.set("n", "<leader>di", function()
				require("dap").step_into()
			end, { desc = "Step into" })
			vim.keymap.set("n", "<leader>dn", function()
				require("dap").step_over()
			end, { desc = "Step over" })

			vim.keymap.set("n", "<leader>dt", function()
				require("dap").terminate()
			end, { desc = "Terminate" })

			vim.keymap.set("n", "<leader>dq", function()
				require("dap").close()
			end, { desc = "Close" })
		end,
	},
	{
		"rcarriga/nvim-dap-ui",
		dependencies = { "mfussenegger/nvim-dap" },
		config = function()
			require("dapui").setup({ floating = {} })

			vim.keymap.set("n", "<leader>du", function()
				require("dapui").toggle()
			end, { desc = "Toggle UI" })

			vim.keymap.set("n", "<leader>de", function()
				require("dapui").eval()
			end, { desc = "Eval" })

			local dap, dapui = require("dap"), require("dapui")
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end
		end,
	},
}
