vim.filetype.add({ extension = { typ = "typst" } })

-- Block keywords that indent the next line. 'function' is deliberately absent:
-- MATLAB convention keeps function bodies at column 0.
local matlab_openers = {
	["if"] = true, ["elseif"] = true, ["else"] = true, ["for"] = true,
	["while"] = true, ["switch"] = true, ["case"] = true, ["otherwise"] = true,
	["try"] = true, ["catch"] = true, ["parfor"] = true, ["spmd"] = true,
}
local matlab_closers = {
	["end"] = true, ["elseif"] = true, ["else"] = true, ["otherwise"] = true, ["catch"] = true,
}

function _G.MatlabIndent()
	local sw = vim.fn.shiftwidth()
	local prev_lnum = vim.fn.prevnonblank(vim.v.lnum - 1)
	if prev_lnum == 0 then return 0 end

	-- Strip inline comments so '%' inside strings doesn't confuse keyword matching.
	local prev_line = vim.fn.getline(prev_lnum):gsub("%s*%%.*$", ""):gsub("%s+$", "")
	local curr_line = vim.fn.getline(vim.v.lnum)
	local prev_indent = vim.fn.indent(prev_lnum)

	local prev_kw = prev_line:match("^%s*(%a[%a%d_]*)")
	local curr_kw = curr_line:match("^%s*(%a[%a%d_]*)")

	local indent = prev_indent
	if prev_kw and matlab_openers[prev_kw] then
		indent = prev_indent + sw
	end
	if curr_kw and matlab_closers[curr_kw] then
		indent = math.max(0, indent - sw)
	end
	return indent
end

vim.api.nvim_create_autocmd("FileType", {
	pattern = "matlab",
	callback = function()
		vim.bo.indentexpr = "v:lua.MatlabIndent()"
		vim.bo.smartindent = false
	end,
})

vim.filetype.add({
	filename = {
		["gitlab-ci.yml"] = "yaml.gitlab",
		["gitlab-ci.yaml"] = "yaml.gitlab",
	},
})

vim.filetype.add({
	extension = {
		jinja = "jinja",
		jinja2 = "jinja",
		j2 = "jinja",
	},
})

vim.filetype.add({
  extension = {
    Containerfile = "dockerfile",
  },
  filename = {
    ["Containerfile"] = "dockerfile",
  },
})


local prefixes = {
  "after_", "before_", "create_", "dot_", "empty_", "encrypted_", "exact_",
  "executable_", "literal_", "modify_", "once_", "onchange_", "private_",
  "readonly_", "remove_", "run_", "symlink_",
}

local function target_name(path)
  local name = vim.fs.basename(path)
  local changed = true
  while changed do
    changed = false
    for _, p in ipairs(prefixes) do
      if vim.startswith(name, p) then
        name = (p == "dot_" and "." or "") .. name:sub(#p + 1)
        changed = true
        break
      end
    end
  end
  return (name:gsub("%.tmpl$", ""))
end

vim.filetype.add({
  pattern = {
    [".*/%.local/share/chezmoi/.*"] = {
      function(path, bufnr)
        return vim.filetype.match({ filename = target_name(path)})
      end,
      { priority = 10 },
    },
  },
})



vim.filetype.add({
	extension = {
		yml = function(path, bufnr)
			if
				path:match("/roles/.+/tasks/.+%.yml$")
				or path:match("/roles/.+/handlers/.+%.yml$")
				or path:match("/playbooks/.+%.yml$")
				or path:match("/group_vars/.+%.yml$")
				or path:match("/host_vars/.+%.yml$")
				or path:match("/inventory/.+%.yml$")
				or path:match("%.ansible%.yml$")
				or path:match("%.ansible$")
			then
				return "yaml.ansible"
			end
			-- fallback to normal yaml
			return "yaml"
		end,

		yaml = function(path, bufnr)
			if
				path:match("/roles/.+/tasks/.+%.yaml$")
				or path:match("/roles/.+/handlers/.+%.yaml$")
				or path:match("/playbooks/.+%.yaml$")
				or path:match("/group_vars/.+%.yaml$")
				or path:match("/host_vars/.+%.yaml$")
				or path:match("/inventory/.+%.yaml$")
				or path:match("%.ansible%.yaml$")
				or path:match("%.ansible$")
			then
				return "yaml.ansible"
			end
			return "yaml"
		end,
	},

	filename = {
		["ansible.yml"] = "yaml.ansible",
		["ansible.yaml"] = "yaml.ansible",
		["site.yml"] = "yaml.ansible",
		["site.yaml"] = "yaml.ansible",
		["main.yml"] = "yaml.ansible",
		["main.yaml"] = "yaml.ansible",
		["playbook.yml"] = "yaml.ansible",
		["playbook.yaml"] = "yaml.ansible",
	},

	pattern = {
		-- Match common Ansible folders
		[".*/group_vars/.*%.ya?ml"] = "yaml.ansible",
		[".*/host_vars/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/.*/(tasks|handlers)/.*%.ya?ml"] = "yaml.ansible",
		[".*/inventory/.*%.ya?ml"] = "yaml.ansible",
		[".*/playbooks/.*%.ya?ml"] = "yaml.ansible",
		[".*/ansible/.*%.ya?ml"] = "yaml.ansible",
		-- Suffix-based override
		[".*%.ansible%.ya?ml"] = "yaml.ansible",
		[".*%.ansible"] = "yaml.ansible",
	},
})
