---@module 'lazy'
---@type LazySpec
return {
  {
    'ThePrimeagen/git-worktree.nvim',
    dependencies = { 'nvim-telescope/telescope.nvim' },
    config = function()
      require('git-worktree').setup {}
      require('telescope').load_extension 'git_worktree'
    end,
    keys = {
      -- List active worktrees & switch between them
      { '<leader>gws', '<cmd>Telescope git_worktree git_worktrees<cr>', desc = 'Switch Worktree' },
      -- Create a brand new worktree path and branch
      { '<leader>gwc', '<cmd>Telescope git_worktree create_git_worktree<cr>', desc = 'Create Worktree' },
    },
  },
}
