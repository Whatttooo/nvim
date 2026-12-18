---@module 'lazy'
---@type LazySpec
return {
  'nvimdev/dashboard-nvim',
  event = 'VimEnter',
  opts = {
    theme = 'doom',
    config = {
      header = vim.split(
        [[
                                                                             
               ████ ██████           █████      ██                     
              ███████████             █████                             
              █████████ ███████████████████ ███   ███████████   
             █████████  ███    █████████████ █████ ██████████████   
            █████████ ██████████ █████████ █████ █████ ████ █████   
          ███████████ ███    ███ █████████ █████ █████ ████ █████  
         ██████  █████████████████████ ████ █████ █████ ████ ██████ 
      ]],
        '\n'
      ),
      center = {
        { icon = ' ', desc = 'Find file', key = 'f', action = 'Telescope find_files' },
        { icon = ' ', desc = 'Recent files', key = 'r', action = 'Telescope oldfiles' },
        { icon = ' ', desc = 'Live grep', key = 'g', action = 'Telescope live_grep' },
        { icon = ' ', desc = 'Config', key = 'c', action = 'Telescope find_files cwd=' .. vim.fn.stdpath 'config' },
        { icon = '󰒲 ', key = 'l', desc = 'Lazy', action = ':Lazy' },
        { icon = ' ', key = 'q', desc = 'Quit', action = ':qa' },
      },
      vertical_center = true,
      footer = {},
    },
  },
  dependencies = { { 'nvim-tree/nvim-web-devicons' } },
}
