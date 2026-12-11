return {
  'nvim-tree/nvim-tree.lua',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  keys = {
    { '<leader>e', '<cmd>NvimTreeToggle<cr>', desc = 'Toggle Tree' },
  },
  ---@type nvim_tree.config
  opts = {
    hijack_cursor = true,
    disable_netrw = true,
  },
  config = function(_, opts)
    require('nvim-tree').setup(opts)

    vim.api.nvim_create_autocmd('User', {
      pattern = 'NvimTreeSetup',
      desc = 'Subscribe file operation events to AstroLSP file operations',
      callback = function()
        local events = require('nvim-tree.api').events
        events.subscribe(events.Event.WillCreateFile, function(args)
          require('astrolsp.file_operations').willCreateFiles(args.fname)
        end)
        events.subscribe(events.Event.FileCreated, function(args)
          require('astrolsp.file_operations').didCreateFiles(args.fname)
        end)
        events.subscribe(events.Event.WillRemoveFile, function(args)
          require('astrolsp.file_operations').willDeleteFiles(args.fname)
        end)
        events.subscribe(events.Event.FileRemoved, function(args)
          require('astrolsp.file_operations').didDeleteFiles(args.fname)
        end)
        events.subscribe(events.Event.WillRenameNode, function(args)
          require('astrolsp.file_operations').willRenameFiles({
            from = args.old_name,
            to = args.new_name,
          })
        end)
        events.subscribe(events.Event.NodeRenamed, function(args)
          require('astrolsp.file_operations').didRenameFiles({
            from = args.old_name,
            to = args.new_name,
          })
        end)
      end,
    })
  end,
}
