return {
  'nvim-mini/mini.statusline',
  event = 'VeryLazy',
  dependencies = { 'AstroNvim/astroui', 'nvim-tree/nvim-web-devicons' },
  opts = function()
    local mini = require('mini.statusline')
    local astroui_condition = require('astroui.status.condition')
    local medium_width = 80
    local astroui = require('astroui')
    local provider = require('astroui.status.provider')

    local mode = {
      text = provider.mode_text(),
      highlight = require('astroui.status.hl').mode_bg,
      short = {
        ['V-LINE'] = 'V-L',
        ['V-BLOCK'] = 'V-B',
        ['S-LINE'] = 'S-L',
        ['S-BLOCK'] = 'S-B',
        SHELL = 'SH',
      },
    }

    local git = {
      branch = provider.git_branch({ separator = { left = astroui.get_icon('GitBranch', 1) } }),
      added = assert(provider.git_diff({ type = 'added', separator = { left = astroui.get_icon('GitAdd', 1) } })),
      changed = assert(
        provider.git_diff({ type = 'changed', separator = { left = astroui.get_icon('GitChange', 1) } })
      ),
      removed = assert(
        provider.git_diff({ type = 'removed', separator = { left = astroui.get_icon('GitDelete', 1) } })
      ),
    }

    local file = {
      icon = provider.file_icon(),
      name = provider.filename(),
      modified = provider.file_modified(),
      readonly = provider.file_read_only(),
      type = provider.filetype(),
    }

    local diagnostics = {
      error = assert(
        provider.diagnostics({ severity = 'ERROR', separator = { left = astroui.get_icon('DiagnosticError', 1) } })
      ),
      warn = assert(
        provider.diagnostics({ severity = 'WARN', separator = { left = astroui.get_icon('DiagnosticWarn', 1) } })
      ),
      info = assert(
        provider.diagnostics({ severity = 'INFO', separator = { left = astroui.get_icon('DiagnosticInfo', 1) } })
      ),
      hint = assert(
        provider.diagnostics({ severity = 'HINT', separator = { left = astroui.get_icon('DiagnosticHint', 1) } })
      ),
    }

    local tools = {
      lsp = provider.lsp_client_names({
        truncate = 0.2,
      }),
      treesitter = provider.treesitter_status(),
      virtual_env = provider.virtual_env(),
    }

    local navigation = {
      ruler = provider.ruler({ pad_ruler = { line = 1, char = 1 } }),
    }

    return {
      content = {
        active = function()
          local narrow = mini.is_truncated(medium_width)
          local wide = not mini.is_truncated(140)
          local mode_text = mode.text()
          local mode_hl = mode.highlight()
          local groups = {}

          -- Omit empty sections so hidden modules do not leave extra padding.
          ---@param hl string
          ---@param ... string?
          local function add(hl, ...)
            local strings = {}
            for i = 1, select('#', ...) do
              local value = select(i, ...)
              if value and value ~= '' then
                strings[#strings + 1] = value
              end
            end
            if #strings > 0 then
              groups[#groups + 1] = { hl = hl, strings = strings }
            end
          end

          -- Left: mode, Git and current file.
          add(mode_hl, narrow and (mode.short[mode_text] or mode_text:sub(1, 1)) or mode_text)
          if not narrow then
            add('StatuslineBranch', git.branch())
          end
          if wide then
            add('StatuslineAdded', git.added())
            add('StatuslineChanged', git.changed())
            add('StatuslineRemoved', git.removed())
          end

          groups[#groups + 1] = '%<'
          add('StatuslineFilename', file.icon(), file.name(), file.modified(), file.readonly())
          groups[#groups + 1] = '%#StatuslineBase#%='

          -- Right: diagnostics.
          if vim.diagnostic.is_enabled({ bufnr = 0 }) then
            local error_count = diagnostics.error()
            add('StatuslineError', error_count)
            if not narrow or error_count == '' then
              add('StatuslineWarn', diagnostics.warn())
            end
            if wide then
              add('StatuslineInfo', diagnostics.info())
              add('StatuslineHint', diagnostics.hint())
            end
          end

          -- Right: language tools, filetype and cursor position.
          if wide and astroui_condition.is_file(0) then
            add('StatuslineLsp', tools.lsp(), tools.treesitter())
            if vim.bo.filetype == 'python' then
              add('StatuslineBase', tools.virtual_env())
            end
          end
          if not narrow then
            add('StatuslineBase', file.type())
          end
          add(mode_hl, navigation.ruler())

          return mini.combine_groups(groups)
        end,
      },
    }
  end,
  config = function(_, opts)
    require('mini.statusline').setup(opts)

    local highlights = {
      StatuslineModeNormal = 'MiniStatuslineModeNormal',
      StatuslineModeInsert = 'MiniStatuslineModeInsert',
      StatuslineModeVisual = 'MiniStatuslineModeVisual',
      StatuslineModeCommand = 'MiniStatuslineModeCommand',
      StatuslineModeReplace = 'MiniStatuslineModeReplace',
      StatuslineModeOther = 'MiniStatuslineModeOther',
      StatuslineBase = 'StatusLine',
      StatuslineFilename = 'StatusLine',
      StatuslineBranch = 'StatusLine',
      StatuslineAdded = 'DiagnosticOk',
      StatuslineChanged = 'DiagnosticWarn',
      StatuslineRemoved = 'DiagnosticError',
      StatuslineError = 'DiagnosticError',
      StatuslineWarn = 'DiagnosticWarn',
      StatuslineInfo = 'DiagnosticInfo',
      StatuslineHint = 'DiagnosticHint',
      StatuslineLsp = 'StatusLine',
      StatuslineRecording = 'DiagnosticError',
    }

    local function setup_highlights()
      for name, link in pairs(highlights) do
        vim.api.nvim_set_hl(0, name, { link = link, default = true })
      end
    end

    setup_highlights()
    vim.api.nvim_create_autocmd('ColorScheme', {
      group = vim.api.nvim_create_augroup('CustomMiniStatusline', { clear = true }),
      callback = setup_highlights,
    })
  end,
}
