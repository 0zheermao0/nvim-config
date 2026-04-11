-- nvimTree
vim.api.nvim_set_keymap('n', '<F2>', ':NvimTreeToggle<CR>', {})
vim.api.nvim_set_keymap('n', 't', '<C-T>', {})
vim.api.nvim_set_keymap('n', 'v', '<C-V>', {})
vim.keymap.set('n', '<leader>t', '<Cmd>ToggleTerm direction=float<CR>', {
    desc = 'Toggle floating terminal' -- 添加一个描述，方便将来查找
})

local pluginKeys = {}
local opts = { noremap = true, silent = true }


return pluginKeys
