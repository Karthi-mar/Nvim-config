-- ~/.config/nvim/lua/config/keymaps.lua
-- All keybindings

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Clear search highlighting
keymap("n", "<Esc>", ":noh<CR>", opts)

-- Save and Quit
keymap("n", "<leader>w", ":w<CR>", opts)
keymap("n", "<leader>q", ":q<CR>", opts)
keymap("n", "<leader>Q", ":qa!<CR>", opts)

-- Window navigation
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- Window splits
keymap("n", "<leader>sv", ":vsplit<CR>", opts)
keymap("n", "<leader>sh", ":split<CR>", opts)
keymap("n", "<leader>sx", ":close<CR>", opts)

-- Resize windows
keymap("n", "<C-Up>", ":resize +2<CR>", opts)
keymap("n", "<C-Down>", ":resize -2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Buffer navigation
keymap("n", "<leader>n", ":bnext<CR>", opts)
keymap("n", "<leader>p", ":bprevious<CR>", opts)
keymap("n", "<leader>d", ":bdelete<CR>", opts)
keymap("n", "<leader>o", ":enew<CR>", opts)

-- Move lines up/down
keymap("n", "<A-j>", ":m .+1<CR>==", opts)
keymap("n", "<A-k>", ":m .-2<CR>==", opts)
keymap("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
keymap("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)

-- Better indenting
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Keep cursor centered when scrolling
keymap("n", "<C-d>", "<C-d>zz", opts)
keymap("n", "<C-u>", "<C-u>zz", opts)
keymap("n", "n", "nzzzv", opts)
keymap("n", "N", "Nzzzv", opts)

-- File explorer (nvim-tree)
keymap("n", "<leader>e", ":NvimTreeToggle<CR>", opts)
keymap("n", "<leader>f", ":NvimTreeFocus<CR>", opts)

-- Telescope (loaded after plugin loads)
vim.api.nvim_create_autocmd("User", {
  pattern = "TelescopePreviewerLoaded",
  callback = function()
    local builtin = require("telescope.builtin")
    keymap("n", "<leader>ff", builtin.find_files, opts)
    keymap("n", "<leader>fg", builtin.live_grep, opts)
    keymap("n", "<leader>fb", builtin.buffers, opts)
    keymap("n", "<leader>fh", builtin.help_tags, opts)
    keymap("n", "<leader>fr", builtin.oldfiles, opts)
    keymap("n", "<leader>fk", builtin.keymaps, opts)
  end,
})

-- Session management
keymap("n", "<leader>ss", ":SessionSave<CR>", opts)
keymap("n", "<leader>sr", ":SessionRestore<CR>", opts)
keymap("n", "<leader>sd", ":SessionDelete<CR>", opts)

-- Line numbers toggle
keymap("n", "<leader>hn", ":set nonumber norelativenumber<CR>", opts)
keymap("n", "<leader>sn", ":set number relativenumber<CR>", opts)

-- Open terminal in split
keymap("n", "<leader>tt", ":split | terminal<CR>", opts)
keymap("n", "<leader>tv", ":vsplit | terminal<CR>", opts)
keymap("t", "<Esc>", "<C-\\><C-n>", opts)

-- Debugging keymaps (DAP)
keymap("n", "<F5>", ":lua require('dap').continue()<CR>", opts)
keymap("n", "<F10>", ":lua require('dap').step_over()<CR>", opts)
keymap("n", "<F11>", ":lua require('dap').step_into()<CR>", opts)
keymap("n", "<F12>", ":lua require('dap').step_out()<CR>", opts)
keymap("n", "<leader>b", ":lua require('dap').toggle_breakpoint()<CR>", opts)
keymap("n", "<leader>B", ":lua require('dap').set_breakpoint(vim.fn.input('Breakpoint condition: '))<CR>", opts)
keymap("n", "<leader>dr", ":lua require('dap').repl.open()<CR>", opts)
keymap("n", "<leader>dl", ":lua require('dap').run_last()<CR>", opts)
keymap("n", "<leader>du", ":lua require('dapui').toggle()<CR>", opts)

-- Trouble (Error/Diagnostic viewer)
keymap("n", "<leader>xx", ":TroubleToggle<CR>", opts)
keymap("n", "<leader>xw", ":TroubleToggle workspace_diagnostics<CR>", opts)
keymap("n", "<leader>xd", ":TroubleToggle document_diagnostics<CR>", opts)
keymap("n", "<leader>xq", ":TroubleToggle quickfix<CR>", opts)
keymap("n", "<leader>xl", ":TroubleToggle loclist<CR>", opts)

-- Mason LSP manager
keymap("n", "<leader>m", ":Mason<CR>", opts)

-- Lazy plugin manager
keymap("n", "<leader>l", ":Lazy<CR>", opts)
