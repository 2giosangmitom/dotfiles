return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'yaml' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    ---@module "astrolsp"
    ---@type AstroLSPOpts
    opts = {
      servers = { 'lemminx' },
    },
  },
}
