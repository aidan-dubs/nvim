return {
	{
		"pewpewnor/pilot.nvim",
		opts = function()
			local pilot = require("pilot")
			return {
				default_executor = {
					file_type = pilot.executors.new_tab,
					project = pilot.executors.split,
				},
				project_run_config_path = vim.fn.stdpath("config") .. "/pilot/projects/{{cwd_name}}.json",
				file_type_run_config_path = vim.fn.stdpath("config") .. "/pilot/filetypes/{{file_type}}.json",
			}
		end,
		keys = {
			{
				"<leader>rr",
				function()
					require("pilot").run_project()
				end,
				desc = "Pilot: Run project",
			},
			{
				"<leader>rf",
				function()
					require("pilot").run_file_type()
				end,
				desc = "Pilot: Run file type",
			},
			{
				"<leader>rp",
				function()
					require("pilot").run_previous_task()
				end,
				desc = "Pilot: Run previous task",
			},
			{
				"<leader>rep",
				function()
					require("pilot").edit_project_run_config()
				end,
				desc = "Pilot: Edit project config",
			},
			{
				"<leader>ref",
				function()
					require("pilot").edit_file_type_run_config()
				end,
				desc = "Pilot: Edit filetype config",
			},
		},
	},
}
