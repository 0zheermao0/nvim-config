-- init.lua (请确保文件名是 init.lua)

-- =============================================================================
--                                 核心编辑器选项
-- =============================================================================
-- 使用 vim.opt 来设置选项，这是 Lua 的标准方式
local opt = vim.opt

-- 外观与界面
opt.number = true             -- 显示行号
opt.relativenumber = true       -- 显示相对行号 (可以和 number 同时开启)
opt.cursorline = true         -- 高亮光标所在行
opt.cursorcolumn = true       -- 高亮光标所在列
opt.scrolloff = 5             -- 上下滚动时，保持光标距离边缘至少5行
-- opt.termguicolors = true      -- 启用真彩色，对于现代主题至关重要
opt.laststatus = 2            -- 总是显示状态栏
-- opt.statusline = "%F%r [HEX=%B][%l,%v,%P] %{strftime('%H:%M')}" -- lualine 会覆盖这个

-- 缩进与制表符
opt.tabstop = 4               -- Tab 宽度为4个空格
opt.shiftwidth = 4            -- 自动缩进宽度为4个空格
opt.softtabstop = 4           -- 按 Tab 键时移动4个空格的宽度
opt.expandtab = true          -- 输入 Tab 时，将其转换为空格

-- 搜索
opt.hlsearch = true           -- 高亮搜索结果
opt.incsearch = true          -- 增量搜索，边输边搜
opt.ignorecase = true         -- 搜索时忽略大小写
opt.smartcase = true          -- 如果搜索词中包含大写字母，则不忽略大小写

-- 行为
opt.mouse = 'a'               -- 在所有模式下启用鼠标
opt.clipboard = 'unnamedplus' -- 与系统剪贴板共享
opt.backspace = 'indent,eol,start' -- 退格键可以删除缩进、换行和开始的字符
opt.timeoutlen = 300          -- 降低按键组合的等待时间 (esc 响应更快)
opt.undofile = true           -- 开启撤销历史文件，重启后可恢复

-- 声音和视觉
opt.visualbell = true         -- 使用视觉提示代替声音

-- 主题
vim.cmd('colorscheme slate')  -- 设置颜色主题
vim.cmd('syntax enable')      -- 启用语法高亮

-- =============================================================================
--                        文件类型特定的自动命令 (Autocmds)
-- =============================================================================
-- 这是修复您问题的关键部分！

-- 创建一个自动命令组，避免重复加载
local ft_group = vim.api.nvim_create_augroup('FileTypeSpecificSettings', { clear = true })

-- 针对 C 和 C++ 文件的特定设置
vim.api.nvim_create_autocmd('FileType', {
  group = ft_group,
  pattern = { 'c', 'cpp' }, -- 仅对 c 和 cpp 文件生效
  callback = function(args)
    -- 设置缓冲区局部(buffer-local)选项，不会影响其他文件
    vim.bo[args.buf].cindent = true
    vim.bo[args.buf].makeprg = 'g++ % -o %<.exe' -- 注意这里不需要那么多转义符
  end,
})

-- 针对 Makefile 的特定设置 (防止 Tab 被转换为空格)
vim.api.nvim_create_autocmd('FileType', {
  group = ft_group,
  pattern = 'make',
  callback = function(args)
    vim.bo[args.buf].expandtab = false
  end,
})


-- =============================================================================
--                              加载插件和自定义配置
-- =============================================================================

-- 加载 Lazy.nvim 和插件定义
require('lazy-init')
require('plugins')

-- 加载自定义模块
require('keybindings')
-- 其余插件配置交给 lazy.nvim 自己管理，避免重复加载与时序问题
-- require('plugin-config.nvim-tree')
-- require('plugin-config.lsp')
-- require('plugin-config.blink')
-- require('plugin-config.term')
-- require('plugin-config.lualine')
-- require('plugin-config.bufferline')
-- require('plugin-config.telescope')
-- require('plugin-config.treesitter')

-- 在 Neovim 启动完成后自动启动 LSP
vim.api.nvim_create_autocmd('VimEnter', {
    pattern = '*',
    callback = function()
        if vim.fn.exists(':LspStart') == 2 then
            vim.cmd('LspStart')
        end
    end
})

