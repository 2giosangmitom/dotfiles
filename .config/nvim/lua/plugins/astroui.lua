return {
  'AstroNvim/astroui',
  ---@module "astroui"
  ---@type AstroUIOpts
  opts = {
    colorscheme = 'catppuccin',
    status = {
      modes = {
        n = { 'NORMAL', 'MiniStatuslineModeNormal' },
        i = { 'INSERT', 'MiniStatuslineModeInsert' },
        v = { 'VISUAL', 'MiniStatuslineModeVisual' },
        V = { 'V-LINE', 'MiniStatuslineModeVisual' },
        [vim.keycode('<C-V>')] = { 'V-BLOCK', 'MiniStatuslineModeVisual' },
        s = { 'SELECT', 'MiniStatuslineModeVisual' },
        S = { 'S-LINE', 'MiniStatuslineModeVisual' },
        [vim.keycode('<C-S>')] = { 'S-BLOCK', 'MiniStatuslineModeVisual' },
        c = { 'COMMAND', 'MiniStatuslineModeCommand' },
        R = { 'REPLACE', 'MiniStatuslineModeReplace' },
        r = { 'PROMPT', 'MiniStatuslineModeOther' },
        ['!'] = { 'SHELL', 'MiniStatuslineModeOther' },
        t = { 'TERMINAL', 'MiniStatuslineModeOther' },
      },
    },
    icons = {
      DiagnosticError = '',
      DiagnosticHint = '󰌵',
      DiagnosticInfo = '󰋼',
      DiagnosticWarn = '',

      DapBreakpoint = '',
      DapBreakpointCondition = '',
      DapBreakpointRejected = '',
      DapLogPoint = '󰛿',
      DapStopped = '󰁕',

      FileModified = '',
      FileReadOnly = '',

      Git = '󰊢',
      GitAdd = '',
      GitBranch = '',
      GitChange = '',
      GitConflict = '',
      GitDelete = '',
      GitIgnored = '◌',
      GitRenamed = '➜',
      GitSign = '▎',
      GitStaged = '✓',
      GitUnstaged = '✗',
      GitUntracked = '★',
    },
  },
}
