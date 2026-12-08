local map = vim.keymap.set

-- Clear search highlight on <Esc>
map({ 'n', 'i', 's' }, '<Esc>', function()
  vim.cmd('nohlsearch')
  return '<Esc>'
end, { expr = true, desc = 'Escape and clear search highlight' })

-- Indent and keep the selection, so it can be repeated
map('x', '<', '<gv', { desc = 'Indent left' })
map('x', '>', '>gv', { desc = 'Indent right' })
map('x', '<Tab>', '>gv', { desc = 'Indent right' })
map('x', '<S-Tab>', '<gv', { desc = 'Indent left' })
