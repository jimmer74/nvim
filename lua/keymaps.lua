-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

vim.keymap.set('n', '<leader>b', function()
  require('telescope.builtin').buffers {
    sort_mru = true,
    ignore_current_buffer = true,
    show_all_buffers = false,
  }
end)
-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Keymap for nvimtree
vim.keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>', { desc = 'Toggle file explorer' })

-- Keymap for vert split terminal
vim.keymap.set('n', '<leader><Enter>', ':vert term<CR>', { desc = 'Spawn vertical split terminal' })
vim.keymap.set('n', '<leader><S-CR>', ':sp|:term<CR>', { desc = 'Spawn horizontal split terminal ' })

-- Keymap for persistence
vim.keymap.set('n', '<leader>ps', function()
  require('persistence').load()
end, { desc = 'load the session for the current directory' })

vim.keymap.set('n', '<leader>pS', function()
  require('persistence').select()
end, { desc = 'select a session to load' }) -- select a session to load
vim.keymap.set('n', '<leader>pl', function()
  require('persistence').load { last = true }
end, { desc = 'load the last session' }) -- load the last session
vim.keymap.set('n', '<leader>pd', function()
  require('persistence').stop()
end, { desc = "stop Persistence => session won't be saved on exit" }) -- stop Persistence => session won't be saved on exit

-- Keymap for FTerm
vim.keymap.set('n', '<C-Cr>', '<CMD>lua require("FTerm").toggle()<CR>', { desc = 'Toggle FTerm (Open)' })
vim.keymap.set('i', '<C-Cr>', '<CMD>lua require("FTerm").toggle()<CR>', { desc = 'Toggle FTerm (Open)' })
vim.keymap.set('t', '<C-Cr>', '<C-\\><C-n><CMD>lua require("FTerm").toggle()<CR>', { desc = 'Toggle FTerm (Close)' })

-- vim: ts=2 sts=2 sw=2 et
