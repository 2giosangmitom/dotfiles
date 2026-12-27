local mise = require('config.mise')

local JAVA_DEBUG = 'http:vscode-java-debug'
local JAVA_TEST = 'http:vscode-java-test'
local SPRING_BOOT = 'http:vscode-spring-boot'

local uv = vim.uv

local function is_readable_file(path)
  local stat = path and uv.fs_stat(path)

  return stat ~= nil and stat.type == 'file' and uv.fs_access(path, 'R') == true
end

local function is_directory(path)
  local stat = path and uv.fs_stat(path)

  return stat ~= nil and stat.type == 'directory' and uv.fs_access(path, 'R') == true
end

local function is_readable_path(path)
  local stat = path and uv.fs_stat(path)

  return stat ~= nil and (stat.type == 'file' or stat.type == 'directory') and uv.fs_access(path, 'R') == true
end

local function extension_path(tool)
  local path = mise.where(tool)
  if not path or path == '' then
    return nil
  end

  path = vim.fs.joinpath(path, 'extension')
  return is_directory(path) and path or nil
end

local function extension_bundles(tool)
  local path = extension_path(tool)
  if not path then
    return {}
  end

  local manifest_path = vim.fs.joinpath(path, 'package.json')

  if not is_readable_file(manifest_path) then
    vim.notify("can't read package.json file in " .. tool, vim.log.levels.WARN)
    return {}
  end

  local manifest_file = io.open(manifest_path, 'r')
  if not manifest_file then
    vim.notify("can't open package.json file in " .. tool, vim.log.levels.WARN)
    return {}
  end

  local content = manifest_file:read('*a')
  manifest_file:close()

  local ok, extension = pcall(vim.json.decode, content)
  if not ok or type(extension) ~= 'table' then
    vim.notify('invalid package.json in ' .. tool, vim.log.levels.ERROR)
    return {}
  end

  local entries = extension.contributes and extension.contributes.javaExtensions
  if type(entries) ~= 'table' then
    return {}
  end

  local bundles = {}

  for _, jar in ipairs(entries) do
    if type(jar) == 'string' then
      local jar_path = vim.fs.normalize(vim.fs.joinpath(path, jar))

      if is_readable_file(jar_path) then
        table.insert(bundles, jar_path)
      end
    end
  end

  return bundles
end

local dap_initialized = false

return {
  {
    'mfussenegger/nvim-jdtls',
    opts = function(_, opts)
      local debug_bundles = extension_bundles(JAVA_DEBUG)
      local test_bundles = extension_bundles(JAVA_TEST)

      -- Bundles
      opts.jdtls = opts.jdtls or {}
      opts.jdtls.init_options = opts.jdtls.init_options or {}
      opts.jdtls.init_options.bundles = opts.jdtls.init_options.bundles or {}

      vim.list_extend(opts.jdtls.init_options.bundles, debug_bundles)
      vim.list_extend(opts.jdtls.init_options.bundles, test_bundles)

      -- Command
      local jdtls = vim.fn.exepath('jdtls')

      if jdtls == '' then
        vim.notify('jdtls executable not found in PATH', vim.log.levels.ERROR)
        jdtls = 'jdtls'
      end

      opts.cmd = { jdtls }

      -- Lombok
      local spring_boot_path = extension_path(SPRING_BOOT)

      local lombok_jar = spring_boot_path
        and vim.fn.globpath(vim.fs.joinpath(spring_boot_path, 'language-server', 'lib'), 'lombok-*.jar', false, true)[1]

      if lombok_jar and is_readable_file(lombok_jar) then
        table.insert(opts.cmd, string.format('--jvm-arg=-javaagent:%s', lombok_jar))
      end

      table.insert(opts.cmd, '--jvm-arg=-Djava.debug.allowUnauthenticatedLoopback=true')

      local previous_root_dir = opts.root_dir
      opts.root_dir = function(path)
        return (previous_root_dir and previous_root_dir(path))
          or (path ~= nil and path ~= '' and vim.fs.dirname(path))
          or nil
      end

      -- Handlers
      opts.jdtls.handlers = vim.tbl_extend('force', opts.jdtls.handlers or {}, {
        ['language/status'] = function() end,
      })

      -- Settings
      opts.jdtls.settings = vim.tbl_deep_extend('force', opts.jdtls.settings or {}, {
        java = {
          signatureHelp = {
            enabled = true,
          },
          eclipse = {
            downloadSources = true,
          },
          configuration = {
            updateBuildConfiguration = 'interactive',
          },
          maven = {
            downloadSources = true,
          },
          gradle = {
            downloadSources = true,
          },
          implementationsCodeLens = {
            enabled = true,
          },
          referencesCodeLens = {
            enabled = true,
          },
          inlayHints = {
            parameterNames = {
              enabled = 'all',
            },
          },
        },
      })

      -- Preserve previous on_attach
      local previous_on_attach = opts.on_attach

      opts.on_attach = function(args)
        -- DAP
        if opts.dap and #debug_bundles > 0 and not dap_initialized then
          local ok, err = pcall(function()
            require('jdtls').setup_dap(opts.dap)

            if opts.dap_main then
              require('jdtls.dap').setup_dap_main_class_configs(opts.dap_main)
            end
          end)

          if ok then
            dap_initialized = true
          else
            vim.notify('Failed to setup Java DAP: ' .. tostring(err), vim.log.levels.ERROR)
          end
        end

        -- Java Test keymaps
        if dap_initialized and opts.test and #test_bundles > 0 then
          local wk = require('which-key')

          wk.add({
            {
              mode = 'n',
              buffer = args.buf,
              { '<leader>t', group = 'test' },
              {
                '<leader>tt',
                function()
                  require('jdtls.dap').test_class({
                    config_overrides = type(opts.test) ~= 'boolean' and opts.test.config_overrides or nil,
                  })
                end,
                desc = 'Run All Tests (Java)',
              },
              {
                '<leader>tr',
                function()
                  require('jdtls.dap').test_nearest_method({
                    config_overrides = type(opts.test) ~= 'boolean' and opts.test.config_overrides or nil,
                  })
                end,
                desc = 'Run Nearest Test (Java)',
              },
              {
                '<leader>tT',
                require('jdtls.dap').pick_test,
                desc = 'Run Test (Java)',
              },
            },
          })
        end

        if previous_on_attach then
          previous_on_attach(args)
        end
      end
    end,
  },

  {
    'JavaHello/spring-boot.nvim',
    ft = { 'java' },
    init = function()
      vim.api.nvim_create_autocmd('FileType', {
        pattern = { 'yaml', 'jproperties' },
        callback = function(args)
          local name = vim.fs.basename(vim.api.nvim_buf_get_name(args.buf))
          local is_app_config = (
            args.match == 'yaml' and (name:match('^application.*%.ya?ml$') or name:match('^bootstrap.*%.ya?ml$'))
          )
            or (
              args.match == 'jproperties'
              and (name:match('^application.*%.properties$') or name:match('^bootstrap.*%.properties$'))
            )
          if is_app_config then
            require('lazy').load({ plugins = { 'spring-boot.nvim' } })
          end
        end,
      })
    end,
    specs = {
      {
        'mfussenegger/nvim-jdtls',
        opts = function(_, opts)
          local path = extension_path(SPRING_BOOT)
          if not path then
            return
          end

          opts.jdtls = opts.jdtls or {}
          opts.jdtls.init_options = opts.jdtls.init_options or {}
          opts.jdtls.init_options.bundles = opts.jdtls.init_options.bundles or {}

          local spring_boot = require('spring_boot')
          local bundles = spring_boot.java_extensions(vim.fs.joinpath(path, 'jars'))

          vim.list_extend(opts.jdtls.init_options.bundles, bundles)
        end,
      },
    },
    config = function()
      local path = extension_path(SPRING_BOOT)
      if not path then
        return
      end

      local spring_boot = require('spring_boot')

      local language_server = spring_boot.get_boot_ls(vim.fs.joinpath(path, 'language-server'))

      if not is_readable_path(language_server) then
        vim.notify('Spring Boot language server not found', vim.log.levels.ERROR)
        return
      end

      local jars = spring_boot.get_jars(vim.fs.joinpath(path, 'jars'))

      if not vim.lsp.handlers['workspace/executeClientCommand'] then
        vim.lsp.handlers['workspace/executeClientCommand'] = spring_boot.execute_client_command
      end

      spring_boot.setup({
        ls_path = language_server,
        jars = jars,
        project_filter = function(root_dir)
          return require('spring_boot.util').has_spring_boot_dependency(root_dir)
        end,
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
