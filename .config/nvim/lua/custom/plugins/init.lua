-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  {
    'NTBBloodbath/doom-one.nvim',
  },
  {
    'alexghergh/nvim-tmux-navigation',
    config = function()
      local nvim_tmux_nav = require 'nvim-tmux-navigation'

      nvim_tmux_nav.setup {
        disable_when_zoomed = true, -- defaults to false
      }

      vim.keymap.set('n', '<C-h>', nvim_tmux_nav.NvimTmuxNavigateLeft)
      vim.keymap.set('n', '<C-j>', nvim_tmux_nav.NvimTmuxNavigateDown)
      vim.keymap.set('n', '<C-k>', nvim_tmux_nav.NvimTmuxNavigateUp)
      vim.keymap.set('n', '<C-l>', nvim_tmux_nav.NvimTmuxNavigateRight)
    end,
  },
  {
    'stevearc/overseer.nvim',
    opts = {
      templates = { 'builtin', 'user.cpp_build' },
    },
  },
  { 'akinsho/toggleterm.nvim', version = '*', config = true },
  {
    'weilbith/nvim-code-action-menu',
    cmd = 'CodeActionMenu',
  },
  { 'flazz/vim-colorschemes' },
  {
    'Civitasv/cmake-tools.nvim',
    opts = {},
  },
  { 'EdenEast/nightfox.nvim' },
  {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      local harpoon = require 'harpoon'

      -- REQUIRED
      harpoon:setup()
      -- REQUIRED

      vim.keymap.set('n', '<leader>hh', function()
        harpoon:list():add()
      end, { desc = 'Add File' })
      vim.keymap.set('n', '<leader>hd', function()
        harpoon:list():remove()
      end, { desc = 'Delete File' })
      vim.keymap.set('n', '<leader>hc', function()
        harpoon:list():clear()
      end, { desc = 'Clear List' })
      vim.keymap.set('n', '<leader><leader>', function()
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end, { desc = 'Harpoon List' })

      vim.keymap.set('n', '1', function()
        harpoon:list():select(1)
      end, { desc = 'Navigate to file 1' })
      vim.keymap.set('n', '2', function()
        harpoon:list():select(2)
      end, { desc = 'Navigate to file 2' })
      vim.keymap.set('n', '3', function()
        harpoon:list():select(3)
      end, { desc = 'Navigate to file 3' })
      vim.keymap.set('n', '4', function()
        harpoon:list():select(4)
      end, { desc = 'Navigate to file 4' })

      -- Toggle previous & next buffers stored within Harpoon list
      vim.keymap.set('n', '<C-Tab>', function()
        harpoon:list():next()
      end)
    end,
  },
}
