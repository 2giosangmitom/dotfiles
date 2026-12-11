return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    lazy = false,
    priority = 10001,
    opts = {
      auto_integrations = true,
      integrations = {
        blink_cmp = {
          style = 'bordered',
        },
      },
      custom_highlights = function(colors)
        return {
          StatuslineModeNormal = { fg = colors.mantle, bg = colors.blue, bold = true },
          StatuslineModeInsert = { fg = colors.mantle, bg = colors.green, bold = true },
          StatuslineModeVisual = { fg = colors.mantle, bg = colors.mauve, bold = true },
          StatuslineModeCommand = { fg = colors.mantle, bg = colors.peach, bold = true },
          StatuslineModeReplace = { fg = colors.mantle, bg = colors.red, bold = true },
          StatuslineModeOther = { fg = colors.mantle, bg = colors.teal, bold = true },
          StatuslineBase = { fg = colors.overlay1, bg = colors.mantle },
          StatuslineFilename = { fg = colors.text, bg = colors.mantle, bold = true },
          StatuslineBranch = { fg = colors.mauve, bg = colors.mantle },
          StatuslineAdded = { fg = colors.green, bg = colors.mantle },
          StatuslineChanged = { fg = colors.yellow, bg = colors.mantle },
          StatuslineRemoved = { fg = colors.red, bg = colors.mantle },
          StatuslineError = { fg = colors.red, bg = colors.mantle },
          StatuslineWarn = { fg = colors.yellow, bg = colors.mantle },
          StatuslineInfo = { fg = colors.sky, bg = colors.mantle },
          StatuslineHint = { fg = colors.teal, bg = colors.mantle },
          StatuslineLsp = { fg = colors.teal, bg = colors.mantle },
          StatuslineRecording = { fg = colors.red, bg = colors.mantle, bold = true },
        }
      end,
    },
  },

  {
    '2giosangmitom/nightfall.nvim',
    dev = true,
    lazy = false,
  },
}
