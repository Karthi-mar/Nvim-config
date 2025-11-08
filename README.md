# My Neovim Configuration

Neovim setup optimized for C, C++, Python, and SQL development.

## 📁 Structure

```
~/.config/nvim/
├── init.lua                 # Main entry point
├── lua/
│   ├── config/
│   │   ├── options.lua      # Vim settings
│   │   ├── keymaps.lua      # Keybindings
│   │   ├── lazy.lua         # Plugin manager setup
│   │   └── autocmds.lua     # Auto commands
│   └── plugins/
│       ├── colorscheme.lua  # Theme
│       ├── treesitter.lua   # Syntax highlighting
│       ├── lsp.lua          # Language servers
│       ├── cmp.lua          # Auto-completion
│       ├── ui.lua           # File tree, telescope, statusline
│       ├── editing.lua      # Editing helpers
│       ├── git.lua          # Git integration
│       ├── debug.lua        # Debugging support
│       └── session.lua      # Session management
```

## 🚀 Installation

### 1. Backup existing config (if any)
```bash
mv ~/.config/nvim ~/.config/nvim.backup
```

### 2. Clone this repository
```bash
git clone https://github.com/YOUR_USERNAME/nvim-config.git ~/.config/nvim
```

### 3. Install dependencies

**Ubuntu/Debian:**
```bash
# Neovim
sudo apt install neovim

# Build tools
sudo apt install build-essential

# Node.js (for LSP)
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt install -y nodejs

# Python
sudo apt install python3 python3-pip

# Utilities
sudo apt install ripgrep fd-find
```

**Arch:**
```bash
sudo pacman -S neovim gcc nodejs npm python python-pip ripgrep fd
```

### 4. Launch Neovim
```bash
nvim
```

Plugins will auto-install on first launch (takes ~1 minute).

### 5. Install language servers
```
:Mason
```

Install:
- `clangd` (C/C++)
- `pyright` (Python)
- `sqlls` (SQL)
- `cpptools` (C/C++ debugger)
- `debugpy` (Python debugger)

## ⌨️ Key Mappings

Leader key: `<Space>`

### General
- `<Space>w` - Save file
- `<Space>q` - Quit
- `<Esc>` - Clear search highlight

### Windows
- `<Space>sv` - Split vertically
- `<Space>sh` - Split horizontally
- `Ctrl+h/j/k/l` - Navigate windows
- `Ctrl+Arrow` - Resize windows

### Buffers
- `<Space>n` - Next buffer
- `<Space>p` - Previous buffer
- `<Space>d` - Delete buffer

### File Explorer
- `<Space>e` - Toggle file tree
- `<Space>f` - Focus file tree

### Fuzzy Finding (Telescope)
- `<Space>ff` - Find files
- `<Space>fg` - Find text (grep)
- `<Space>fb` - Find buffers
- `<Space>fr` - Recent files
- `<Space>fk` - Find keymaps

### Terminal
- `<Space>tt` - Open terminal (horizontal)
- `<Space>tv` - Open terminal (vertical)
- `Esc` - Exit terminal mode

### LSP
- `gd` - Go to definition
- `gr` - Show references
- `K` - Hover documentation
- `<Space>rn` - Rename
- `<Space>ca` - Code action
- `[d` / `]d` - Previous/Next error

### Debugging
- `F5` - Start/Continue
- `F10` - Step over
- `F11` - Step into
- `F12` - Step out
- `<Space>b` - Toggle breakpoint
- `<Space>du` - Toggle debug UI

### Errors
- `<Space>xx` - Toggle error list
- `<Space>xd` - Document errors

### Editing
- `gcc` - Comment line
- `gc` (visual) - Comment block
- `Alt+j/k` - Move lines up/down
- `<` / `>` (visual) - Indent

## 🎨 Customization

### Change colorscheme
Edit `lua/plugins/colorscheme.lua`:
```lua
return {
  "folke/tokyonight.nvim",  -- Change this line
  ...
}
```

Popular alternatives:
- `"catppuccin/nvim"`
- `"rebelot/kanagawa.nvim"`
- `"navarasu/onedark.nvim"`

### Add more language servers
1. Open Mason: `:Mason`
2. Find and install LSP (press `i`)
3. Add to `lua/plugins/lsp.lua`:
```lua
lspconfig.YOUR_LSP.setup({
  capabilities = capabilities,
})
```

## 📝 Notes

- Terminal auto-starts in insert mode
- Sessions auto-save on exit
- Whitespace trimmed on save
- Yanked text briefly highlighted

## 🆘 Troubleshooting

**Plugins not installing?**
- Check internet connection
- Run `:Lazy sync`

**LSP not working?**
- Verify language server installed: `:Mason`
- Check LSP status: `:LspInfo`
- Run health check: `:checkhealth`

**Terminal not working?**
- Make sure you're pressing `i` to enter insert mode in terminal
- Use `Esc` to exit terminal mode, then navigate with `Ctrl+k/j`
