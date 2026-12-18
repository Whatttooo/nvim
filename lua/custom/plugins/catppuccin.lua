---@module 'lazy'
---@type LazySpec
return {
  'catppuccin/nvim',
  name = 'catppuccin', -- repo is called "nvim", so give the plugin a real name
  lazy = false,
  priority = 1000, -- load before other start plugins so highlights are ready
  opts = {
    flavour = 'mocha', -- latte, frappe, macchiato, mocha
    transparent_background = true,
    styles = { comments = {} }, -- no italics
    integrations = {
      blink_cmp = true,
      dashboard = true,
      fidget = true,
      gitsigns = true,
      harpoon = true,
      mason = true,
      mini = { enabled = true },
      neotree = true,
      noice = true,
      notify = true,
      render_markdown = true,
      telescope = { enabled = true },
      treesitter = true,
      ufo = true,
      which_key = true,
    },
  },
}
