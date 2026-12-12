return {
  'folke/trouble.nvim',
  dependencies = { 'AstroNvim/astroui' },
  event = { 'BufReadPost', 'BufNewFile' },
  cmd = { 'Trouble' },
  opts = {
    modes = {
      lsp = {
        win = { position = 'right' },
      },
    },
  },
  config = function(_, opts)
    local trouble = require('trouble')
    trouble.setup(opts)

    local separator = require('astroui').get_icon('FoldClosed', 1)
    local symbols = trouble.statusline({
      mode = 'lsp_document_symbols',
      groups = {},
      title = false,
      filter = { range = true },
      format = separator .. '{kind_icon}{symbol.name:Normal}',
      hl_group = 'WinBar',
    })

    _G.TroubleWinbar = function()
      if vim.g.statusline_winid == vim.api.nvim_get_current_win() and vim.bo.buftype == '' and symbols.has() then
        return vim.trim(symbols.get():sub(#separator + 1))
      end
      return ''
    end

    vim.o.winbar = '%!v:lua.TroubleWinbar()'
  end,
  keys = {
    { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', desc = 'Diagnostics (Trouble)' },
    { '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', desc = 'Buffer Diagnostics (Trouble)' },
    { '<leader>cs', '<cmd>Trouble symbols toggle<cr>', desc = 'Symbols (Trouble)' },
    { '<leader>cS', '<cmd>Trouble lsp toggle<cr>', desc = 'LSP references/definitions/... (Trouble)' },
    { '<leader>xL', '<cmd>Trouble loclist toggle<cr>', desc = 'Location List (Trouble)' },
    { '<leader>xQ', '<cmd>Trouble qflist toggle<cr>', desc = 'Quickfix List (Trouble)' },
    {
      '[q',
      function()
        if require('trouble').is_open() then
          ---@diagnostic disable-next-line: missing-parameter, missing-fields
          require('trouble').prev({ skip_groups = true, jump = true })
        else
          local ok, err = pcall(vim.cmd.cprev)
          if not ok then
            vim.notify(err, vim.log.levels.ERROR)
          end
        end
      end,
      desc = 'Previous Trouble/Quickfix Item',
    },
    {
      ']q',
      function()
        if require('trouble').is_open() then
          ---@diagnostic disable-next-line: missing-parameter, missing-fields
          require('trouble').next({ skip_groups = true, jump = true })
        else
          local ok, err = pcall(vim.cmd.cnext)
          if not ok then
            vim.notify(err, vim.log.levels.ERROR)
          end
        end
      end,
      desc = 'Next Trouble/Quickfix Item',
    },
  },
}
