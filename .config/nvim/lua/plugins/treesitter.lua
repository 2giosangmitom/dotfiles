return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  opts_extend = { 'ensure_installed' },
  opts = {
    ensure_installed = {},
  },
  config = function(_, opts)
    local TS = require('nvim-treesitter')
    TS.setup(opts)
    TS.install(opts.ensure_installed)
    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('user_treesitter', { clear = true }),
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}
