return {
  'AstroNvim/astroui',
  ---@module "astroui"
  ---@type AstroUIOpts
  opts = {
    colorscheme = require('config.theme').colorscheme,
    status = {
      modes = {
        n = { 'NORMAL', 'StatuslineModeNormal' },
        i = { 'INSERT', 'StatuslineModeInsert' },
        v = { 'VISUAL', 'StatuslineModeVisual' },
        V = { 'V-LINE', 'StatuslineModeVisual' },
        [vim.keycode('<C-V>')] = { 'V-BLOCK', 'StatuslineModeVisual' },
        s = { 'SELECT', 'StatuslineModeVisual' },
        S = { 'S-LINE', 'StatuslineModeVisual' },
        [vim.keycode('<C-S>')] = { 'S-BLOCK', 'StatuslineModeVisual' },
        c = { 'COMMAND', 'StatuslineModeCommand' },
        R = { 'REPLACE', 'StatuslineModeReplace' },
        r = { 'PROMPT', 'StatuslineModeOther' },
        ['!'] = { 'SHELL', 'StatuslineModeOther' },
        t = { 'TERMINAL', 'StatuslineModeOther' },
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

      FoldClosed = '',
      FoldOpened = '',
      FoldSeparator = ' ',
    },
  },
}
