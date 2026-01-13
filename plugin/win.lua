-- win.nvim/plugin/win.lua
vim.api.nvim_create_user_command("WinMode", require("win").start, {})
