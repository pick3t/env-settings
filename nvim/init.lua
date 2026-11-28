-- Disable built-in netrw early (replaced by snacks.explorer & oil.nvim)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Unified leader key: <Space>
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Ensure ~/.local/bin is in PATH (for tree-sitter CLI, etc.)
local local_bin = vim.fn.expand("~/.local/bin")
if not vim.env.PATH:find(local_bin, 1, true) then
  vim.env.PATH = local_bin .. ":" .. vim.env.PATH
end

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.commands")
require("config.lazy")
