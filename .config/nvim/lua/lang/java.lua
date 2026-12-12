local mise = require('config.mise')

local function extension_path(tool)
  local path = mise.where(tool)
  return path and vim.fs.joinpath(path, 'extension')
end

local function java_bundles()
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
  return vim.list_extend(bundles, require('spring_boot').java_extensions())
end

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
      handlers = { jdtls = false },
      config = {
        jdtls = {
          handlers = {
            ['language/status'] = function() end,
          },
          cmd_env = {
            JAVA_TOOL_OPTIONS = '-Djava.import.generatesMetadataFilesAtProjectRoot=false',
          },
        },
      },
    },
  },

  {
    'mfussenegger/nvim-jdtls',
    ft = 'java',
    dependencies = {
      'AstroNvim/astrolsp',
      'JavaHello/spring-boot.nvim',
      'mfussenegger/nvim-dap',
    },
    config = function()
      local path = mise.where('vfox:tinnet/vfox-jdtls')
      if not path then
        vim.notify('JDTLS is not installed through mise', vim.log.levels.WARN)
        return
      end

      local spring_boot_path = extension_path('http:vscode-spring-boot')
      local lombok_jar = spring_boot_path
        and vim.fn.globpath(vim.fs.joinpath(spring_boot_path, 'language-server', 'lib'), 'lombok-*.jar', false, true)[1]
      local bundles = java_bundles()
      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'java' },
        callback = function(args)
          local filename = vim.api.nvim_buf_get_name(args.buf)
          local config = vim.deepcopy(vim.lsp.config.jdtls) or {}
          local root = vim.fs.root(args.buf, config.root_markers) or vim.fs.dirname(filename)
          local workspace = vim.fs.joinpath(vim.fn.stdpath('cache'), 'jdtls', vim.fn.sha256(root))
          config.root_dir = root
          config.cmd = { vim.fs.joinpath(path, 'bin', 'jdtls'), '-data', workspace }
          if lombok_jar then
            config.cmd[#config.cmd + 1] = '--jvm-arg=-javaagent:' .. lombok_jar
          end
          config.init_options.bundles = vim.deepcopy(bundles)
          require('jdtls').start_or_attach(config, {
            dap = {
              hotcodereplace = 'auto',
              config_overrides = {},
            },
          }, {
            bufnr = args.buf,
          })
        end,
      })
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
}
