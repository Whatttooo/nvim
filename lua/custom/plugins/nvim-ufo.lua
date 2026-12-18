---@module 'lazy'
---@type LazySpec
return {
  'kevinhwang91/nvim-ufo',
  dependencies = { 'kevinhwang91/promise-async' },
  event = 'BufReadPost', -- attach before the first file's folds are needed
  init = function()
    -- ufo needs folds open by default and a fold gutter
    vim.o.foldcolumn = '1'
    vim.o.foldlevel = 99
    vim.o.foldlevelstart = 99
    vim.o.foldenable = true

    -- tell every LSP server it may send folding ranges
    vim.lsp.config('*', {
      capabilities = {
        textDocument = {
          foldingRange = { dynamicRegistration = false, lineFoldingOnly = true },
        },
      },
    })
  end,
  opts = {},
}
