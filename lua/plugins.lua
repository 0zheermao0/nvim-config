-- Lazy.nvim 插件配置
local plugins = {
  -- file explorer
  {
    'nvim-tree/nvim-tree.lua',
    config = function()
      require('plugin-config.nvim-tree')
    end
  },

  -- LSP
  {
    'neovim/nvim-lspconfig',
    lazy = false,
    priority = 100,
    config = function()
      -- 修复 Neovim 0.11+ 的兼容性问题
      vim.api.nvim_create_autocmd('FileType', {
        callback = function()
          -- 空回调，只是为了创建这个自动命令组
        end,
        group = vim.api.nvim_create_augroup('nvim.lsp.enable', { clear = true }),
      })

      require('plugin-config.lsp')
    end
  },

  -- 自动补全 blink.cmp
  {
    'saghen/blink.cmp',
    version = '*',
    lazy = false,
    dependencies = {
      'rafamadriz/friendly-snippets',
    },
    opts_extend = { 'sources.default' },
    config = function()
      require('plugin-config.blink')
    end,
  },

  -- Treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('plugin-config.treesitter')
    end
  },

  -- Terminal
  {
    'akinsho/toggleterm.nvim',
    version = '*',
    config = function()
      require('plugin-config.term')
    end
  },

  -- 状态栏
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require('plugin-config.lualine')
    end
  },

  -- 标签栏
  {
    'akinsho/bufferline.nvim',
    version = '*',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require('plugin-config.bufferline')
    end
  },

  -- 模糊查找
  {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.2',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      require('plugin-config.telescope')
    end
  },

  -- 如果需要启用 Copilot，取消下面的注释
  -- { 'github/copilot.vim' },
  -- {
  --   'Exafunction/windsurf.nvim',
  --   dependencies = {
  --       'nvim-lua/plenary.nvim',
  --       'hrsh7th/nvim-cmp',
  --   },
  --   config = function()
  --       require('codeium').setup({
  --       })
  --   end
  -- },
}

-- 设置 Lazy.nvim
require('lazy').setup(plugins, {
  -- 选项配置
  ui = {
    border = 'rounded',
  },
  performance = {
    rtp = {
      disabled_plugins = {
        'gzip',
        'tarPlugin',
        'tohtml',
        'tutor',
        'zipPlugin',
      },
    },
  },
})
