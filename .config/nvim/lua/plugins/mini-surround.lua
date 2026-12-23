return {
  'nvim-mini/mini.surround',
  event = { 'BufReadPost', 'BufNewFile' },
  opts = {
    mappings = {
      add = 'gsa',
      delete = 'gsd',
      find = 'gsf',
      find_left = 'gsF',
      highlight = 'gsh',
      replace = 'gsr',
      suffix_last = 'gl',
      suffix_next = 'gn',
    },
  },
}
