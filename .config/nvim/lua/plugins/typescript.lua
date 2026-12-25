local mise = require('config.mise')

return {
  {
    'mfussenegger/nvim-dap',
    opts = function()
      local path = mise.where('github:microsoft/vscode-js-debug')
      if not path then
        return
      end

      local server = vim.fs.joinpath(path, 'src', 'dapDebugServer.js')
      if not vim.uv.fs_stat(server) then
        return
      end

      local dap = require('dap')
      for _, adapter in ipairs({ 'node', 'chrome', 'msedge' }) do
        local pwaType = 'pwa-' .. adapter
        dap.adapters[pwaType] = {
          type = 'server',
          host = 'localhost',
          port = '${port}',
          executable = {
            command = 'node',
            args = { server, '${port}' },
          },
        }
        dap.adapters[adapter] = function(cb, config)
          local nativeAdapter = dap.adapters[pwaType]

          config.type = pwaType

          if type(nativeAdapter) == 'function' then
            nativeAdapter(cb, config)
          else
            cb(nativeAdapter)
          end
        end
      end
    end,
  },
}
