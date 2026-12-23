return {
  -- {
  --   '2giosangmitom/nightfall.nvim',
  --   dev = true,
  --   lazy = false,
  --   priority = 10001,
  --   opts = function()
  --     local lualine = require('nightfall.lualine')
  --     local overrides = {}
  --
  --     for _, flavor in ipairs(require('nightfall').flavors) do
  --       overrides[flavor] = function(colors)
  --         local theme = lualine.get(flavor)
  --         local git_bg = theme.normal.b.bg
  --         local base_bg = theme.normal.c.bg
  --         local function mode(name)
  --           return vim.tbl_extend('force', theme[name].a, { bold = true })
  --         end
  --
  --         return {
  --           StatuslineModeNormal = mode('normal'),
  --           StatuslineModeInsert = mode('insert'),
  --           StatuslineModeVisual = mode('visual'),
  --           StatuslineModeCommand = mode('command'),
  --           StatuslineModeReplace = mode('replace'),
  --           StatuslineModeOther = mode('terminal'),
  --           StatuslineBase = theme.normal.c,
  --           StatuslineFilename = { fg = colors.fg, bg = base_bg, bold = true },
  --           StatuslineBranch = theme.normal.b,
  --           StatuslineAdded = { fg = colors.green, bg = git_bg },
  --           StatuslineChanged = { fg = colors.yellow, bg = git_bg },
  --           StatuslineRemoved = { fg = colors.red, bg = git_bg },
  --           StatuslineError = { fg = colors.red, bg = base_bg },
  --           StatuslineWarn = { fg = colors.yellow, bg = base_bg },
  --           StatuslineInfo = { fg = colors.sky, bg = base_bg },
  --           StatuslineHint = { fg = colors.teal, bg = base_bg },
  --           StatuslineLsp = { fg = colors.teal, bg = base_bg },
  --           StatuslineRecording = { fg = colors.red, bg = base_bg, bold = true },
  --         }
  --       end
  --     end
  --
  --     return { highlight_overrides = overrides }
  --   end,
  -- },

  {
    'folke/tokyonight.nvim',
    priority = 1000,
    opts = {},
  },
}
