local map = Snacks.keymap.set

-- Better indenting
map('x', '<', '<gv', { desc = 'Indent left' })
map('x', '>', '>gv', { desc = 'Indent right' })

-- Clear highlights
map('n', '<esc>', '<cmd>nohlsearch<cr>', { desc = 'Clear highlights' })
map('n', '<leader>l', '<cmd>Lazy<cr>', { desc = 'Lazy' })
