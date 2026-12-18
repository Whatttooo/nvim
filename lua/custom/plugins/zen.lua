---@module 'lazy'
---@type LazySpec
return {
  'folke/zen-mode.nvim',
  cmd = 'ZenMode',
  keys = {
    { '<leader>z', '<cmd>ZenMode<cr>', desc = 'Toggle zen mode' },
  },
  opts = {
    window = {
      backdrop = 0.95,
      width = 1, -- full editor width, so the text does not move
      height = 1,
      options = {
        signcolumn = 'no',
        number = false,
        relativenumber = false,
        cursorline = false,
        foldcolumn = '0',
        list = false,
      },
    },
    plugins = {
      options = { enabled = true, ruler = false, showcmd = false, laststatus = 0 },
      twilight = { enabled = true }, -- dim everything except the block around the cursor
      gitsigns = { enabled = true }, -- hide git signs while in zen
      tmux = { enabled = false },
    },
    on_open = function() vim.diagnostic.enable(false) end,
    on_close = function() vim.diagnostic.enable(true) end,
  },
}
