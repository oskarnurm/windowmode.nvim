-- windowmode.nvim/plugin/windowmode.lua
vim.api.nvim_create_user_command("WindowMode", require("windowmode").start, {})
