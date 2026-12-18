---@module 'lazy'
---@type LazySpec
return {
  'folke/noice.nvim',
  event = 'VeryLazy',
  opts = {
    lsp = {
      -- override markdown rendering so that other plugins use Treesitter
      override = {
        ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
        ['vim.lsp.util.stylize_markdown'] = true,
      },
    },
    presets = {
      bottom_search = false, -- search uses the same centred popup as other commands
      command_palette = true, -- cmdline and popupmenu together
      long_message_to_split = true, -- long messages go to a split
      inc_rename = false, -- input dialog for inc-rename.nvim
      lsp_doc_border = true, -- border on hover docs and signature help
    },
    views = {
      -- centre the command line. noice only takes a number or percentage for
      -- the row, so the completion menu below it is computed from the editor
      -- height at startup and can drift a few rows after a terminal resize.
      cmdline_popup = {
        position = { row = '50%', col = '50%' },
        size = { width = 60, height = 'auto' },
      },
      popupmenu = {
        relative = 'editor',
        position = { row = math.floor(vim.o.lines * 0.5) + 2, col = '50%' },
        size = { width = 60, height = 10 },
        border = { style = 'rounded', padding = { 0, 1 } },
      },
    },
  },
  dependencies = {
    'MunifTanjim/nui.nvim',
    -- OPTIONAL:
    --   `nvim-notify` is only needed, if you want to use the notification view.
    --   If not available, we use `mini` as the fallback
    'rcarriga/nvim-notify',
  },
}
