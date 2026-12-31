return {
  {
    'folke/tokyonight.nvim',
    opts = {
      style = 'night',
    },
  },

  {
    'folke/noice.nvim',
    opts = {
      presets = {
        lsp_doc_border = true,
        inc_rename = true,
      },
    },
  },

  {
    '2giosangmitom/nightfall.nvim',
    dev = true,
    lazy = true,
    init = function()
      vim.g.nightfall_dev = true
    end,
    opts = {},
  },
}
