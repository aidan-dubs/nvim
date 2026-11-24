local function get_toggleterm_terminal()
	local ok, terminal = pcall(require, "toggleterm.terminal")
	if ok then
		return terminal
	end

	vim.notify("ToggleTerm is unavailable: " .. tostring(terminal), vim.log.levels.ERROR)
	return nil
end

local function close_other_terms(keep_id)
	local terms_mod = get_toggleterm_terminal()
	if not terms_mod then
		return
	end
	local terms = terms_mod.get_all(true)
	for _, term in ipairs(terms) do
		if term.id ~= keep_id and term:is_open() then
			term:close()
		end
	end
end

local function toggle_term_exclusive(id, name, direction)
	local terms = get_toggleterm_terminal()
	if not terms then
		return
	end
	local term = terms.get_or_create_term(id, nil, direction, name)

	if term:is_open() then
		term:close()
		return
	end

	close_other_terms(term.id)
	term:open(nil, direction)
end

local function rotate_focused_term_direction()
	local terms = get_toggleterm_terminal()
	if not terms then
		return
	end
	local focused_id = terms.get_focused_id()
	if not focused_id then
		vim.notify("ToggleTerm: No focused terminal to rotate.", vim.log.levels.WARN)
		return
	end

	local term = terms.get(focused_id, true)
	if not term then
		vim.notify("ToggleTerm: Focused terminal not found.", vim.log.levels.WARN)
		return
	end

	local next_direction = {
		float = "horizontal",
		horizontal = "vertical",
		vertical = "float",
		tab = "float",
	}
	local direction = next_direction[term.direction] or "float"

	term:close()
	close_other_terms(term.id)
	term:open(nil, direction)
	if direction == "float" and term.window and vim.api.nvim_win_is_valid(term.window) then
		vim.api.nvim_set_option_value("winbar", "", { win = term.window })
	end
end

local term_keys = {
	{
		"<A-cr>",
		function()
			toggle_term_exclusive(1, "Terminal 1")
		end,
		mode = { "n", "i", "t" },
		desc = "ToggleTerm: Terminal 1",
	},
	{
		"<A-r>",
		rotate_focused_term_direction,
		mode = { "n", "i", "t" },
		desc = "ToggleTerm: Rotate focused direction",
	},
	{
		"<A-1>",
		function()
			toggle_term_exclusive(1, "Terminal 1")
		end,
		mode = { "n", "i", "t" },
		desc = "ToggleTerm: Terminal 1",
	},
	{
		"<A-2>",
		function()
			toggle_term_exclusive(2, "Terminal 2")
		end,
		mode = { "n", "i", "t" },
		desc = "ToggleTerm: Terminal 2",
	},
	{
		"<A-3>",
		function()
			toggle_term_exclusive(3, "Terminal 3")
		end,
		mode = { "n", "i", "t" },
		desc = "ToggleTerm: Terminal 3",
	},
}

return {

	{
		"akinsho/toggleterm.nvim",
		version = "*",

		opts = {
			autochdir = true,
			float_opts = {
				title_pos = "left",
				border = vim.o.winborder,
			},
			highlights = {
				Normal = { link = "NONE" },
				NormalFloat = { link = "NONE" },
				FloatBorder = { link = "FloatBorder" },
			},
			winbar = {
				enabled = true,
				name_formatter = function(term) --  term: Terminal
					return term.name
				end,
			},
			size = function(term)
				if term.direction == "horizontal" then
					return 15
				elseif term.direction == "vertical" then
					return 54
				end
			end,
			-- open_mapping = [[<M-cr>]],
			direction = "float",
			shade_terminals = true,
			terminal_mappings = true,
			insert_mappings = true,
		},
		keys = term_keys,
	},
}
