return {
  {
    'AstroNvim/astrocore',
    opts = {
      treesitter = {
        ensure_installed = { 'java' },
      },
    },
  },

  {
    'mason-org/mason-lspconfig.nvim',
    opts = {
      ensure_installed = { 'jdtls' },
    },
  },

  {
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        java = { 'google-java-format' },
      },
    },
  },

  {
    'nvim-java/nvim-java',
    ft = 'java',
    dependencies = {
      'MunifTanjim/nui.nvim',
      'JavaHello/spring-boot.nvim',
    },
    opts = {
      jdtls = {
        path = nil,
        auto_install = false,
      },
      lombok = {
        enable = false,
      },
      java_test = {
        enable = true,
        path = nil,
        auto_install = false,
      },
      java_debug_adapter = {
        enable = true,
        path = nil,
        auto_install = false,
      },
      spring_boot_tools = {
        enable = true,
        version = 'latest',
        auto_install = true,
      },
      jdk = {
        auto_install = false,
        version = '25',
      },
    },
    config = function(_, opts)
      require('java').setup(opts)
    end,
  },
}
