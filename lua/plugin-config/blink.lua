require('blink.cmp').setup({
  keymap = {
    preset = 'enter',

    -- 手动触发补全
    ['<C-Space>'] = { 'show', 'show_documentation', 'hide_documentation' },

    -- 候选导航
    ['<Tab>'] = { 'show_and_insert_or_accept_single', 'select_next', 'fallback' },
    ['<S-Tab>'] = { 'select_prev', 'fallback' },
    ['<Down>'] = { 'select_next', 'fallback' },
    ['<Up>'] = { 'select_prev', 'fallback' },

    -- 确认补全
    ['<CR>'] = { 'accept', 'fallback' },
    ['<Right>'] = { 'accept', 'fallback' },
  },

  appearance = {
    use_nvim_cmp_as_default = true,
    nerd_font_variant = 'normal',
  },

  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },

  completion = {
    menu = {
      auto_show = true,
    },
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 200,
      treesitter_highlighting = true,
    },
    ghost_text = {
      enabled = true,
    },
  },

  signature = {
    enabled = true,
  },
})
