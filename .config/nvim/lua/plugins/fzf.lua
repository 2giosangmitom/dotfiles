return {
  'ibhagwan/fzf-lua',
  dependencies = { 'nvim-mini/mini.icons' },
  event = 'VimEnter',
  ---@module "fzf-lua"
  ---@type fzf-lua.Config
  opts = {
    { 'default-prompt' },
    fzf_colors = true,
    defaults = {
      file_icons = 'mini',
      git_icons = true,
    },
    files = { cwd_prompt = false },
  },
  keys = {
    { '<leader>ff', '<cmd>FzfLua files<cr>', desc = 'Find files' },
    { '<leader>fb', '<cmd>FzfLua buffers<cr>', desc = 'Find buffers' },
    { '<leader>ft', '<cmd>FzfLua live_grep<cr>', desc = 'Find text' },
  },
  config = function(_, opts)
    local fzf = require('fzf-lua')
    fzf.setup(opts)
    fzf.register_ui_select()
  end,
}
