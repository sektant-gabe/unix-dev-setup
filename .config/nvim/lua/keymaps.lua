-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- greatest remap ver
vim.keymap.set('x', '<leader>p', [["_dP]])

-- TIP: Disable arrow keys in normal mode
vim.keymap.set('n', '<left>', '')
vim.keymap.set('n', '<right>', '')
vim.keymap.set('n', '<up>', '')
vim.keymap.set('n', '<down>', '')

vim.keymap.set('n', '<leader>w', '<cmd>:w<CR>', { desc = 'Save' })
vim.keymap.set('n', '<leader>q', '<cmd>:q<CR>', { desc = 'Quit' })

vim.keymap.set('n', '<leader>tl', '<cmd>:colorscheme chelalight<CR>', { desc = 'Light Theme' })
vim.keymap.set('n', '<leader>td', '<cmd>:colorscheme brookstream<CR>', { desc = 'Dark Theme' })
vim.keymap.set('n', '<leader>to', '<cmd>:so<CR>', { desc = 'Source config' })

vim.keymap.set('n', 'o', "<cmd>:call append(line('.'), '')<CR>")
vim.keymap.set('n', 'O', "<cmd>:call append(line('.')-1, '')<CR>")

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

vim.keymap.set('n', '<leader>cb', '<cmd>:CMakeBuild<CR>', { desc = 'Build' })
vim.keymap.set('n', '<leader>ci', '<cmd>:CMakeInstall<CR>', { desc = 'Install' })
vim.keymap.set('n', '<leader>cr', '<cmd>:CMakeRun<CR>', { desc = 'Run' })

vim.keymap.set('i', 'jk', '<Esc>', { silent = true })
vim.keymap.set('i', 'kj', '<Esc>', { silent = true })
-- Highlight when yanking (copying) text

--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})
-------- undotree --------
-- F5 to show the undotrree
vim.keymap.set('n', '<F4>', ':UndotreeToggle<cr>', { silent = true, desc = 'undotree' })
-- don't take up too much horizontal space
vim.g.undotree_SplitWidth = 25
-- focus the undotree when displayed
vim.g.undotree_SetFocusWhenToggle = 1
-- save horizontal space
vim.g.undotree_ShortIndicators = 1

vim.keymap.set('n', 'H', '^', { silent = true, desc = 'Start of line' })
vim.keymap.set('n', 'L', '$', { silent = true, desc = 'End of line' })
vim.keymap.set('n', 'Y', 'y$', { desc = 'Yank to end of line' })
vim.keymap.set('n', 'D', 'd$', { desc = 'Delete to end of line' })

vim.keymap.set('v', 'H', '^', { silent = true, desc = 'Start of line' })
vim.keymap.set('v', 'L', '$', { silent = true, desc = 'End of line' })

vim.keymap.set('n', '<C-Up>', ':resize +2<CR>', { desc = 'Increase window height' })
vim.keymap.set('n', '<C-Down>', ':resize -2<CR>', { desc = 'Decrease window height' })
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', { desc = 'Decrease window width' })
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', { desc = 'Increase window width' })
-- Better indenting in visual mode
vim.keymap.set('v', '<', '<gv', { desc = 'Indent left and reselect' })
vim.keymap.set('v', '>', '>gv', { desc = 'Indent right and reselect' })
-- Move lines up/down
vim.keymap.set('n', '<A-j>', ':m .+1<CR>==', { desc = 'Move line down' })
vim.keymap.set('n', '<A-k>', ':m .-2<CR>==', { desc = 'Move line up' })
vim.keymap.set('v', '<A-j>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
vim.keymap.set('v', '<A-k>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })
vim.keymap.set('n', '<leader>tD', '<cmd>lua vim.diagnostic.enable()<cr>', { desc = 'Enable Diagnostics' })
vim.keymap.set('n', '<leader>td', '<cmd>lua vim.diagnostic.disable()<cr>', { desc = 'Disable Diagnostics' })
-- Buffer navigation
vim.keymap.set('n', '<leader><Tab>', ':bnext<CR>', { desc = 'Next buffer' })

-- Performance improvements
vim.opt.redrawtime = 10000
vim.opt.maxmempattern = 20000
-- vim: ts=2 sts=2 sw=2 et
