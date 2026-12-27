local keymap = vim.keymap

keymap.set('x', '<', '<gv', { desc = 'Outdent and keep the selection' })
keymap.set('x', '>', '>gv', { desc = 'Indent and keep the selection' })

keymap.set('x', '<Space>c*', '*Ncgn', { noremap = false, desc = 'Refactor selection, forward' })
keymap.set('x', '<Space>c#', '#cgN', { noremap = false, desc = 'Refactor selection, backward' })
