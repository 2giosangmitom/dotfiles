return {
  {
    'mfussenegger/nvim-dap',
    keys = {
      {
        '<leader>dB',
        function()
          require('dap').set_breakpoint(vim.fn.input('Breakpoint condition: '))
        end,
        desc = 'Breakpoint Condition',
      },
      {
        '<leader>db',
        function()
          require('dap').toggle_breakpoint()
        end,
        desc = 'Toggle Breakpoint',
      },
      {
        '<leader>dc',
        function()
          require('dap').continue()
        end,
        desc = 'Run/Continue',
      },
      {
        '<leader>dC',
        function()
          require('dap').run_to_cursor()
        end,
        desc = 'Run to Cursor',
      },
      {
        '<leader>dg',
        function()
          require('dap').goto_()
        end,
        desc = 'Go to Line (No Execute)',
      },
      {
        '<leader>di',
        function()
          require('dap').step_into()
        end,
        desc = 'Step Into',
      },
      {
        '<leader>dj',
        function()
          require('dap').down()
        end,
        desc = 'Down',
      },
      {
        '<leader>dk',
        function()
          require('dap').up()
        end,
        desc = 'Up',
      },
      {
        '<leader>dl',
        function()
          require('dap').run_last()
        end,
        desc = 'Run Last',
      },
      {
        '<leader>do',
        function()
          require('dap').step_out()
        end,
        desc = 'Step Out',
      },
      {
        '<leader>dO',
        function()
          require('dap').step_over()
        end,
        desc = 'Step Over',
      },
      {
        '<leader>dP',
        function()
          require('dap').pause()
        end,
        desc = 'Pause',
      },
      {
        '<leader>dr',
        function()
          require('dap').repl.toggle()
        end,
        desc = 'Toggle REPL',
      },
      {
        '<leader>ds',
        function()
          require('dap').session()
        end,
        desc = 'Session',
      },
      {
        '<leader>dt',
        function()
          require('dap').terminate()
        end,
        desc = 'Terminate',
      },
      {
        '<leader>du',
        function()
          require('dap-view').toggle()
        end,
        desc = 'Toggle dap view',
      },
      {
        '<leader>de',
        function()
          require('dap-view').hover()
        end,
        mode = { 'n', 'x' },
        desc = 'Evaluate expression',
      },
      {
        '<leader>dw',
        function()
          require('dap-view').add_expr()
        end,
        mode = { 'n', 'x' },
        desc = 'Watch expression',
      },
    },
    config = function()
      local astroui = require('astroui')
      local dap_icons = {
        DapBreakpoint = { sign = astroui.get_icon('DapBreakpoint'), texthl = 'DiagnosticInfo' },
        DapBreakpointCondition = { sign = astroui.get_icon('DapBreakpointCondition'), texthl = 'DiagnosticInfo' },
        DapBreakpointRejected = { sign = astroui.get_icon('DapBreakpointRejected'), texthl = 'DiagnosticError' },
        DapLogPoint = { sign = astroui.get_icon('DapLogPoint'), texthl = 'DiagnosticInfo' },
        DapStopped = { sign = astroui.get_icon('DapStopped'), texthl = 'DiagnosticWarn' },
      }
      for name, sign in pairs(dap_icons) do
        vim.fn.sign_define(name, { text = sign.sign, texthl = sign.texthl })
      end
    end,
  },

  {
    'igorlfs/nvim-dap-view',
    version = vim.version.range('1.*'),
    ---@module "dap-view"
    ---@type dapview.Config
    opts = {
      auto_toggle = true,
    },
  },
}
