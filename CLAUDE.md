# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

**Keep this file up to date** - When making changes to the codebase (adding plugins, changing conventions, modifying architecture), update this file to reflect those changes.

## Overview

This is a Neovim configuration based on **kickstart-modular.nvim**. It's a minimalist, modular starting point—not a full distribution. The philosophy is to keep things small and well-documented.

## Code Formatting

Lua code is formatted with stylua. Configuration is in `.stylua.toml`:
- 160 column width, 2-space indentation, single quotes preferred

Run formatter: `stylua lua/` or use `<leader>f` within Neovim.

CI runs stylua checks on PRs via `.github/workflows/stylua.yml`.

**Modeline:** All Lua files end with `-- vim: ts=2 sts=2 sw=2 et` which ensures consistent indentation (2 spaces, no tabs) regardless of the user's Neovim settings. This matches the stylua config.

## Health Check

Run `:checkhealth kickstart` to verify system requirements (git, make, unzip, ripgrep).

## Architecture

**Plugin Manager:** lazy.nvim (auto-bootstraps on first run)

**Entry Point:** `init.lua` loads in order:
1. Leader key setup (`<space>`)
2. `lua/options.lua` - Neovim settings
3. `lua/keymaps.lua` - Basic keymaps and autocommands
4. `lua/lazy-bootstrap.lua` - Installs lazy.nvim if missing
5. `lua/lazy-plugins.lua` - Plugin specifications

**Plugin Organization:**
- `lua/kickstart/plugins/` - Core plugin configs (one file per plugin)
- `lua/custom/plugins/` - User additions (add new plugins here)

**Key Plugins:**
- `lspconfig.lua` - LSP setup via mason.nvim
- `telescope.lua` - Fuzzy finder
- `treesitter.lua` - Syntax highlighting
- `blink-cmp.lua` - Autocompletion
- `conform.lua` - Formatting
- `gitsigns.lua` - Git integration

## Plugin Configuration Pattern

```lua
return {
  {
    'author/plugin',
    event = 'VimEnter',        -- lazy loading
    dependencies = { ... },
    opts = { ... },            -- passed to setup()
    config = function() end,   -- custom setup
  }
}
```

## Keymap Conventions

- `<leader>` is `<space>`
- `<leader>s` - Search (Telescope)
- `<leader>h` - Git hunks
- `<leader>t` - Toggles
- `<leader>f` - Format buffer
- `gr*` prefix - LSP actions (grn=rename, gra=actions, grr=references)

## LSP

Servers are managed by mason.nvim. Currently configured: `lua_ls`.

To add a new server, edit `lua/kickstart/plugins/lspconfig.lua` and add to the `servers` table.

## Adding Modules/Plugins

### Enable Built-in Optional Plugins

In `lua/lazy-plugins.lua`, uncomment the relevant require line:
- `debug` - DAP debugging
- `lint` - nvim-lint
- `autopairs` - Auto bracket pairing
- `indent_line` - Indent guides
- `neo-tree` - File tree explorer

### Add Custom Plugins

Create a new file in `lua/custom/plugins/` with your plugin spec:

**Example: `lua/custom/plugins/surround.lua`**
```lua
return {
  {
    'kylechui/nvim-surround',
    event = 'VeryLazy',
    opts = {},
  }
}
```

Or add directly to `lua/custom/plugins/init.lua`:
```lua
return {
  { 'tpope/vim-sleuth' },
  { 'numToStr/Comment.nvim', opts = {} },
}
```

### Common lazy.nvim Options

- `event` - Lazy load trigger: `'VeryLazy'`, `'BufReadPost'`, `'InsertEnter'`
- `ft` - Load for specific filetypes: `ft = { 'python', 'lua' }`
- `cmd` - Load on command: `cmd = 'Telescope'`
- `keys` - Load on keymap: `keys = { { '<leader>x', '<cmd>Something<cr>' } }`
- `dependencies` - Plugins to load first
- `opts` - Table passed to `plugin.setup(opts)`
- `config` - Function for custom setup logic

After adding plugins, restart Neovim or run `:Lazy` to install.

## Sanity Tests

Run these headless commands to check for errors:

```bash
# Check Lua syntax for custom plugins
nvim --headless -c "luafile lua/custom/plugins/go.lua" -c "q" 2>&1
nvim --headless -c "luafile lua/custom/plugins/languages.lua" -c "q" 2>&1

# Check Lazy plugin health
nvim --headless -c "Lazy health" -c "q" 2>&1

# Run full healthcheck
nvim --headless -c "checkhealth" -c "q" 2>&1
```

No output on luafile means success. Errors print to stderr.
