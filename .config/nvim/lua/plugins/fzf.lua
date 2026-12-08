return {
  'ibhagwan/fzf-lua',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  ---@module "fzf-lua"
  ---@type fzf-lua.Config|{}
  opts = {
    { 'default-prompt' },
    fzf_colors = true,
    defaults = {
      file_icons = true,
      git_icons = true,
    },
    files = { cwd_prompt = false },
  },
  keys = {
    { '<leader>ff', '<cmd>FzfLua files<cr>', desc = 'Find files' },
    { '<leader>fb', '<cmd>FzfLua buffers<cr>', desc = 'Find buffers' },
  },
}
