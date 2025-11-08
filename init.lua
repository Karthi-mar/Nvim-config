-- ~/.config/nvim/init.lua
-- Main entry point - loads all other config files

-- Set leader key FIRST
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load configuration modules
require("config.options")    -- Vim options
require("config.keymaps")    -- Keybindings
require("config.lazy")       -- Plugin manager setup
require("config.autocmds")   -- Auto commands (optional)
