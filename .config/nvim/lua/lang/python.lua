return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'python' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    opts = {
      servers = { 'ty', 'ruff' },
      config = {
        ruff = {
          on_attach = function(client)
            client.server_capabilities.hoverProvider = false
          end,
        },
      },
    },
  },

  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        python = { name = 'ruff' },
      },
    },
  },
}
