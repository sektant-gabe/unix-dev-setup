-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  {
    'NTBBloodbath/doom-one.nvim',
    config = function()
      -- Add color to cursor
      vim.g.doom_one_cursor_coloring = true
      -- Set :terminal colors
      vim.g.doom_one_terminal_colors = false
      -- Enable italic comments
      vim.g.doom_one_italic_comments = false
      -- Enable TS support
      vim.g.doom_one_enable_treesitter = true
      -- Color whole diagnostic text or only underline
      vim.g.doom_one_diagnostics_text_color = true
      -- Enable transparent background
      vim.g.doom_one_transparent_background = true

      -- Pumblend transparency
      vim.g.doom_one_pumblend_enable = true
      vim.g.doom_one_pumblend_transparency = 20

      -- Plugins integration
      vim.g.doom_one_plugin_telescope = true
      vim.g.doom_one_plugin_dashboard = true

      -- vim.cmd.colorscheme 'doom-one'
    end,
  },
  { 'flazz/vim-colorschemes' },
  {
    'Civitasv/cmake-tools.nvim',
    opts = {},
  },
  { 'EdenEast/nightfox.nvim' },
  -- {
  --   'kelly-lin/ranger.nvim',
  --   config = function()
  --     require('ranger-nvim').setup { replace_netrw = true }
  --     vim.api.nvim_set_keymap('n', '<leader>e', '', {
  --       noremap = true,
  --       callback = function()
  --         require('ranger-nvim').open(true)
  --       end,
  --     })
  --   end,
  -- },
  {
    'mikavilpas/yazi.nvim',
    version = '*', -- use the latest stable version
    event = 'VeryLazy',
    dependencies = {
      { 'nvim-lua/plenary.nvim', lazy = true },
    },
    keys = {
      -- 👇 in this section, choose your own keymappings!
      {
        '<leader>e',
        mode = { 'n', 'v' },
        '<cmd>Yazi<cr>',
        desc = 'File [E]xplorer',
      },
      -- {
      --   -- Open in the current working directory
      --   '<leader>en',
      --   '<cmd>Yazi cwd<cr>',
      --   desc = "Open the file manager in nvim's working directory",
      -- },
      {
        '<c-up>',
        '<cmd>Yazi toggle<cr>',
        desc = 'Resume the last yazi session',
      },
    },
    ---@type YaziConfig | {}
    opts = {
      -- if you want to open yazi instead of netrw, see below for more info
      open_for_directories = false,
      keymaps = {
        show_help = '<f1>',
      },
    },
    -- 👇 if you use `open_for_directories=true`, this is recommended
    init = function()
      -- mark netrw as loaded so it's not loaded at all.

      -- More details: https://github.com/mikavilpas/yazi.nvim/issues/802
      vim.g.loaded_netrwPlugin = 1
    end,
  },
  {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = { 'nvim-lua/plenary.nvim' },
  },
}
