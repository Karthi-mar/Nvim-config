-- ~/.config/nvim/lua/config/lazy.lua
-- Plugin manager setup

-- Install lazy.nvim if not already installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load all plugins from plugins folder
require("lazy").setup("plugins", {
  change_detection = {
    notify = false, -- Don't notify on config changes
  },
})
