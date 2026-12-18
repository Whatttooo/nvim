vim.cmd 'set expandtab'
vim.cmd 'set tabstop=2'
vim.cmd 'set softtabstop=2'
vim.cmd 'set shiftwidth=2'
vim.keymap.set('n', '<leader>e', '<cmd>Neotree reveal<cr>', { desc = 'Neo-tree reveal', silent = true })

vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })
-- VS code style move highlighted code around - awesome.
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv")

vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')

-- pastes what is on the clipboard and keeps it instead of saving the just deleted thing.
vim.keymap.set('x', '<leader>p', '"_dP')

-- Dismiss Noice messages
vim.keymap.set('n', '<leader>nd', '<CMD>NoiceDismiss<CR>', { desc = 'Dismiss Noice messages' })

-- nvim-ufo: replace the built-in zR/zM, which reset foldlevel and fight ufo
vim.keymap.set('n', 'zR', function() require('ufo').openAllFolds() end, { desc = 'Open all folds' })
vim.keymap.set('n', 'zM', function() require('ufo').closeAllFolds() end, { desc = 'Close all folds' })
vim.keymap.set('n', 'zK', function() require('ufo').peekFoldedLinesUnderCursor() end, { desc = 'Peek folded lines' })

-- add missing imports
vim.keymap.set('n', '<leader>ci', function()
  vim.lsp.buf.code_action {
    ---@diagnostic disable-next-line: assign-type-mismatch
    context = { only = { 'source.addMissingImports.ts' }, diagnostics = {} },
    apply = true,
  }
end, { desc = 'Add missing imports' })
