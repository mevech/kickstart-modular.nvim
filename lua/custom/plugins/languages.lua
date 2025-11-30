-- Dart, Terraform, Helm language support
local languages_config = {
  -- Treesitter parsers
  {
    'nvim-treesitter/nvim-treesitter',
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { 'dart', 'terraform', 'hcl' })
    end,
  },

  -- Formatters
  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        dart = { 'dart_format' },
        terraform = { 'terraform_fmt' },
        tf = { 'terraform_fmt' },
        ['terraform-vars'] = { 'terraform_fmt' },
      },
    },
  },

  -- Mason tools
  {
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        'terraform-ls',
        'tflint',
        'helm-ls',
        -- Note: dartls uses Dart SDK's LSP, not Mason
      })
    end,
  },
}

-- Setup LSP servers and linters after plugins are loaded
vim.api.nvim_create_autocmd('User', {
  pattern = 'VeryLazy',
  callback = function()
    local capabilities = require('blink.cmp').get_lsp_capabilities()
    local lspconfig = require 'lspconfig'

    -- Dart LSP (uses Dart SDK's built-in LSP)
    lspconfig.dartls.setup {
      capabilities = capabilities,
    }

    -- Terraform LSP
    lspconfig.terraformls.setup {
      capabilities = capabilities,
    }

    -- Helm LSP
    lspconfig.helm_ls.setup {
      capabilities = capabilities,
      settings = {
        ['helm-ls'] = {
          yamlls = {
            path = 'yaml-language-server',
          },
        },
      },
    }

    -- Setup tflint linter for Terraform
    local lint = require 'lint'
    lint.linters_by_ft['terraform'] = { 'tflint' }
    lint.linters_by_ft['tf'] = { 'tflint' }
  end,
  once = true,
})

return languages_config
-- vim: ts=2 sts=2 sw=2 et
