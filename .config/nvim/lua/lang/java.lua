local mise = require('config.mise')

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
    'stevearc/conform.nvim',
    opts = {
      formatters_by_ft = {
        java = { 'google-java-format' },
      },
    },
  },

  {
    'AstroNvim/astrolsp',
    ---@module "astrolsp"
    ---@type AstroLSPOpts
    opts = {
      config = {
        jdtls = {
          cmd_env = {
            JAVA_TOOL_OPTIONS = '-Djava.import.generatesMetadataFilesAtProjectRoot=false',
          },
        },
      },
    },
  },

  {
    'nvim-java/nvim-java',
    ft = 'java',
    dependencies = {
      'MunifTanjim/nui.nvim',
      'JavaHello/spring-boot.nvim',
      'mfussenegger/nvim-dap',
    },
    opts = {
      jdtls = {
        path = mise.where('vfox:tinnet/vfox-jdtls'),
        auto_install = false,
      },
      lombok = {
        enable = true,
        auto_install = true,
      },
      java_test = {
        enable = true,
        path = vim.fs.joinpath(mise.where('http:vscode-java-test'), 'extension'),
        auto_install = false,
      },
      java_debug_adapter = {
        enable = true,
        path = vim.fs.joinpath(mise.where('http:vscode-java-debug'), 'extension'),
        auto_install = false,
      },
      spring_boot_tools = {
        enable = true,
        path = vim.fs.joinpath(mise.where('http:vscode-spring-boot'), 'extension'),
        auto_install = false,
      },
      jdk = {
        auto_install = false,
        version = '25',
      },
    },
    config = function(_, opts)
      require('java').setup(opts)
      local ls_path = vim.fs.joinpath(opts.spring_boot_tools.path, 'language-server')
      local jars = vim.fn.globpath(ls_path, '*language-server*.jar', false, true)
      require('spring_boot').setup({
        ls_path = jars[1],
      })
      vim.lsp.enable('jdtls')
    end,
  },
}
