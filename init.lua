--// KEYMAPS --//

-- Ctrl + p to search with Everything
vim.keymap.set('n', '<C-p>', '<cmd>Telescope everything<cr>', {silent = true})

-- Ctrl + f to search for files in current directory 
vim.keymap.set('n', '<C-f>', function()
  local dir = vim.fn.expand('%:p:h')
  if dir == '' then
    dir = vim.fn.getcwd()
  end
  require('telescope.builtin').find_files({ cwd = dir })
end, {
  silent = true
})