---@module 'lazy'
---@type LazySpec
return {
  'folke/tokyonight.nvim',
  lazy = false,
  priority = 1000, -- load before other start plugins so highlights are ready
  opts = {
    transparent = true,
    styles = { comments = { italic = false } },
  },
}
