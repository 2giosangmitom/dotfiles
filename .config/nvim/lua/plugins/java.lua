local mise = require('config.mise')

local function extension_path(tool)
  local path = mise.where(tool)
  return path and vim.fs.joinpath(path, 'extension')
end

return {
  {
    'mfussenegger/nvim-jdtls',
    dependencies = { 'JavaHello/spring-boot.nvim' },
    opts = function(_, opts)
      local spring_boot_path = extension_path('http:vscode-spring-boot')
      local lombok_jar =
        vim.fn.globpath(vim.fs.joinpath(spring_boot_path, 'language-server', 'lib'), 'lombok-*.jar', false, true)[1]

      local bundles = {}
      for _, tool in ipairs({ 'http:vscode-java-debug', 'http:vscode-java-test' }) do
        local path = extension_path(tool)
        if path then
          local manifest = vim.fn.readfile(vim.fs.joinpath(path, 'package.json'))
          local extension = vim.json.decode(table.concat(manifest, '\n'))
          for _, jar in ipairs(extension.contributes.javaExtensions or {}) do
            bundles[#bundles + 1] = vim.fs.normalize(vim.fs.joinpath(path, jar))
          end
        end
      end
      vim.list_extend(bundles, require('spring_boot').java_extensions())

      opts.cmd = {
        vim.fn.exepath('jdtls'),
        '--jvm-arg=-javaagent:' .. lombok_jar,
        '--jvm-arg=-Djava.debug.allowUnauthenticatedLoopback=true',
      }
      opts.jdtls = {
        init_options = {
          bundles = bundles,
        },
      }
    end,
  },

  {
    'JavaHello/spring-boot.nvim',
    ft = { 'java', 'yaml', 'jproperties' },
    config = function()
      local path = extension_path('http:vscode-spring-boot')
      if not path then
        return
      end

      local spring_boot = require('spring_boot')
      spring_boot.setup({
        ls_path = spring_boot.get_boot_ls(vim.fs.joinpath(path, 'language-server')),
        jars = spring_boot.get_jars(vim.fs.joinpath(path, 'jars')),
        project_filter = require('spring_boot.util').has_spring_boot_dependency,
      })
    end,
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
    'neovim/nvim-lspconfig',
    opts = {
      servers = {
        lemminx = {},
      },
    },
  },
}
