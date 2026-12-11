return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'c', 'cpp' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    opts = {
      servers = { 'clangd' },
    },
  },
}
