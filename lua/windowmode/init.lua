-- windowmode.nvim/lua/windowmode/init.lua
local M = {}

M.start = function()
	local mappings = {
		["="] = "=",
		[">"] = ">",
		["<"] = "<",
		["o"] = "o",
		["-"] = "-",
		["+"] = "+",
		["r"] = "r",
		["q"] = "q",
		["s"] = "s",
		["v"] = "v",
		["w"] = "w",
		["R"] = "R",
		["x"] = "x",
		["h"] = "h",
		["j"] = "j",
		["k"] = "k",
		["l"] = "l",
		["H"] = "H",
		["J"] = "J",
		["K"] = "K",
		["L"] = "L",
		["T"] = "T",
		["_"] = "_",
		["|"] = "|",
	}

	local running = true
	while running do
		vim.api.nvim_echo({ { " -- WINDOW MODE -- ", "WarningMsg" } }, false, {})
		local input = vim.fn.getcharstr()
		if mappings[input] then
			local ok, _ = pcall(vim.api.nvim_command, "wincmd " .. input)
			vim.cmd.redraw()
			if not ok then
				vim.notify("Action not available in current layout", vim.log.levels.ERROR)
			end
		else
			running = false
			vim.api.nvim_echo({ { "", "" } }, false, {})
			local key = vim.api.nvim_replace_termcodes(input, true, false, true)
			vim.api.nvim_feedkeys(key, "m", false)
		end
	end
end

return M
