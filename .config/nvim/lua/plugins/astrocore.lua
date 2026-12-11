return {
  'AstroNvim/astrocore',
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'AstroNvim/astroui' },
  lazy = false,
  priority = 10000,
  keys = {
    {
      'H',
      function()
        require('astrocore.buffer').nav(-1)
      end,
      desc = 'Prev buffer',
    },
    {
      'L',
      function()
        require('astrocore.buffer').nav(1)
      end,
    },
  },
  opts = function()
    local astroui = require('astroui')

    ---@module "astrocore"
    ---@type AstroCoreOpts
    local ret = {
      treesitter = {
        enabled = true,
        highlight = true,
        indent = true,
        auto_install = false,
        auto_install_cli = false,
        ensure_installed = { 'vim', 'vimdoc' },
      },
      diagnostics = {
        virtual_text = true,
        virtual_lines = false,
        update_in_insert = false,
        underline = true,
        severity_sort = true,
        jump = {
          on_jump = function(_, bufnr)
            vim.diagnostic.open_float({ bufnr = bufnr, scope = 'cursor', focus = false })
          end,
        },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = astroui.get_icon('DiagnosticError'),
            [vim.diagnostic.severity.HINT] = astroui.get_icon('DiagnosticHint'),
            [vim.diagnostic.severity.WARN] = astroui.get_icon('DiagnosticWarn'),
            [vim.diagnostic.severity.INFO] = astroui.get_icon('DiagnosticInfo'),
          },
        },
      },
      options = {
        opt = {
          autoread = true,
          relativenumber = true,
          scrolloff = 8,
          sidescrolloff = 8,
          winborder = 'rounded',
          laststatus = 3,
          conceallevel = 2,
          winblend = 0,
          confirm = true,
          smoothscroll = true,
          jumpoptions = 'view',
          inccommand = 'nosplit',
          shiftwidth = 2,
          tabstop = 2,
          softtabstop = 2,
          expandtab = true,
          shiftround = true,
          smartindent = true,
        },
        g = {
          loaded_netrw = 1,
          loaded_netrwPlugin = 1,
        },
      },
    }

    return ret
  end,
  opts_extend = { 'treesitter.ensure_installed' },
  config = function(_, opts)
    require('astrocore').setup(opts)

    -- AstroCore's on_load hook requires lazy.nvim.
    vim.schedule(function()
      local treesitter = require('astrocore.treesitter')
      treesitter.installed(true)
      treesitter.install(opts.treesitter.ensure_installed)
    end)
  end,
}
