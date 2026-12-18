---@module 'lazy'
---@type LazySpec
return {
  'folke/twilight.nvim',
  cmd = { 'Twilight', 'TwilightEnable', 'TwilightDisable' },
  opts = {
    dimming = {
      alpha = 0.25, -- how faded the dimmed text is, lower is fainter
      -- blend towards catppuccin mocha's base colour. Normal has no background
      -- while transparent_background is on, so the hex is the fallback.
      -- macchiato #24273a, frappe #303446, tokyonight-night #1a1b26
      color = { 'Normal', '#1e1e2e' },
    },
    context = 10, -- lines kept bright above and below the cursor
    treesitter = true, -- dim by code block rather than a fixed line count
  },
}
