return {
  'folke/snacks.nvim',
  lazy = false,
  priority = 1000,
  dependencies = { 'nvim-mini/mini.icons' },
  ---@type snacks.Config
  opts = {
    bigfile = {
      enabled = true,
      config = function(opts, defaults)
        opts.setup = function(ctx)
          defaults.setup(ctx)
          vim.b[ctx.buf].snacks_indent = false
          vim.b[ctx.buf].snacks_scroll = false
          vim.b[ctx.buf].snacks_words = false
        end
      end,
    },
    dashboard = {
      enabled = true,
      preset = {
        pick = function(cmd, opts)
          require('fzf-lua')[cmd](opts)
        end,
        keys = {
          { icon = ' ', key = 'f', desc = 'Find File', action = ":lua Snacks.dashboard.pick('files')" },
          { icon = ' ', key = 'n', desc = 'New File', action = ':ene | startinsert' },
          { icon = ' ', key = 't', desc = 'Find Text', action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = ' ', key = 'r', desc = 'Recent Files', action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = ' ', key = 's', desc = 'Restore Session', section = 'session' },
          { icon = '󰒲 ', key = 'l', desc = 'Lazy', action = ':Lazy', enabled = package.loaded.lazy },
          { icon = ' ', key = 'q', desc = 'Quit', action = ':qa' },
        },
      },
    },
    explorer = { enabled = true },
    indent = { enabled = true },
    input = { enabled = true },
    lazygit = { enabled = true },
    notifier = { enabled = true, timeout = 3000 },
    picker = { enabled = true, ui_select = false },
    scroll = { enabled = true },
    terminal = { enabled = true },
    words = { enabled = true },
    toggle = { enabled = true },
  },
  keys = {
    {
      '<leader>e',
      function()
        Snacks.explorer()
      end,
      desc = 'Toggle Explorer',
    },
    {
      '<leader>cr',
      function()
        Snacks.rename.rename_file()
      end,
      desc = 'Rename file',
    },
    {
      '<leader>bd',
      function()
        Snacks.bufdelete()
      end,
      desc = 'Delete buffer',
    },
    {
      '<leader>bo',
      function()
        Snacks.bufdelete.other()
      end,
      desc = 'Delete other buffers',
    },
    {
      '<leader>gg',
      function()
        Snacks.lazygit()
      end,
      desc = 'LazyGit',
    },
    {
      '<leader>tt',
      function()
        Snacks.terminal.toggle()
      end,
      desc = 'Toggle terminal',
    },
    {
      '<C-/>',
      function()
        Snacks.terminal.toggle()
      end,
      mode = { 'n', 't' },
      desc = 'Toggle terminal',
    },
    {
      '<C-_>',
      function()
        Snacks.terminal.toggle()
      end,
      mode = { 'n', 't' },
      desc = 'Toggle terminal',
    },
    {
      '<leader>nh',
      function()
        Snacks.notifier.show_history()
      end,
      desc = 'Notification history',
    },
    {
      '<leader>nd',
      function()
        Snacks.notifier.hide()
      end,
      desc = 'Dismiss notifications',
    },
    {
      '<leader>fd',
      function()
        Snacks.dashboard()
      end,
      desc = 'Dashboard',
    },
    {
      ']r',
      function()
        Snacks.words.jump(vim.v.count1)
      end,
      desc = 'Next reference',
    },
    {
      '[r',
      function()
        Snacks.words.jump(-vim.v.count1)
      end,
      desc = 'Previous reference',
    },
  },
  config = function(_, opts)
    require('snacks').setup(opts)

    Snacks.util.icon = function(name, cat)
      return require('mini.icons').get(cat, name)
    end
  end,
}
