return {
  'j-hui/fidget.nvim',
  event = 'LspAttach',
  opts = function()
    return {
      progress = {
        display = {
          group_style = 'FidgetTitle',
          icon_style = 'FidgetTitle',
          progress_style = 'Question',
          done_style = 'OkMsg',
        },
      },
      notification = {
        configs = {
          default = vim.tbl_extend('force', require('fidget.notification').default_config, {
            group_style = 'FidgetTitle',
            icon_style = 'FidgetTitle',
          }),
        },
        window = {
          normal_hl = 'FidgetTask',
          winblend = 0,
        },
      },
    }
  end,
}
