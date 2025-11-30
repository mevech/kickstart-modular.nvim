-- Go language support using go.nvim

-- Display tabs as 4 spaces in Go files (Go uses real tabs)
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'go',
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = false
  end,
})

return {
  {
    'ray-x/go.nvim',
    dependencies = {
      'ray-x/guihua.lua',
      'neovim/nvim-lspconfig',
      'nvim-treesitter/nvim-treesitter',
    },
    event = { 'CmdlineEnter' },
    ft = { 'go', 'gomod' },
    build = ':lua require("go.install").update_all_sync()',
    opts = {
      -- Linter
      linter = 'golangci-lint',
      linter_flags = { '--fast' },

      -- LSP
      lsp_cfg = true,
      lsp_gofumpt = true,
      lsp_keymaps = false, -- use your own keymaps

      -- Diagnostics
      diagnostic = {
        hdlr = true,
        underline = true,
        virtual_text = { spacing = 2, prefix = '' },
        signs = true,
        update_in_insert = false,
      },
    },
  },

  -- Treesitter parsers for Go
  {
    'nvim-treesitter/nvim-treesitter',
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { 'go', 'gomod', 'gosum', 'gowork' })
    end,
  },

  -- Mason tools (ensures tools are installed)
  {
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        'gopls',
        'goimports',
        'golangci-lint',
        'golines',
      })
    end,
  },

  -- Formatter (extend conform.nvim for Go)
  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        go = { 'golines' },
      },
      formatters = {
        golines = {
          prepend_args = { '--max-len=80' },
        },
      },
    },
  },
}
-- vim: ts=2 sts=2 sw=2 et
