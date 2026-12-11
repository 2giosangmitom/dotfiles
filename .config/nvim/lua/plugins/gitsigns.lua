return {
  'lewis6991/gitsigns.nvim',
  event = 'BufReadPost',
  opts = function()
    local get_icon = require('astroui').get_icon
    return {
      signs = {
        add = { text = get_icon('GitSign') },
        change = { text = get_icon('GitSign') },
        delete = { text = get_icon('GitSign') },
        topdelete = { text = get_icon('GitSign') },
        changedelete = { text = get_icon('GitSign') },
        untracked = { text = get_icon('GitSign') },
      },
      signs_staged = {
        add = { text = get_icon('GitSign') },
        change = { text = get_icon('GitSign') },
        delete = { text = get_icon('GitSign') },
        topdelete = { text = get_icon('GitSign') },
        changedelete = { text = get_icon('GitSign') },
        untracked = { text = get_icon('GitSign') },
      },
    }
  end,
}
