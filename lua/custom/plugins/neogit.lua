-- Neogit - A Magit-like git interface for Neovim
return {
  {
    'NeogitOrg/neogit',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'sindrets/diffview.nvim',
      'nvim-telescope/telescope.nvim',
    },
    cmd = 'Neogit',
    opts = {
      integrations = {
        telescope = true,
        diffview = true,
      },
    },
  },
}

-- vim: ts=2 sts=2 sw=2 et
