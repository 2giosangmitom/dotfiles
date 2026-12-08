return {
  'nvim-mini/mini.basics',
  lazy = false,
  opts = {
    options = {
      basics = true,
      extra_ui = true,
      win_borders = 'auto',
    },
    mappings = {
      basic = true,
      windows = false,
      move_with_alt = true,
      search = true,
    },
  },
}
