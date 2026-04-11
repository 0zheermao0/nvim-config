local blink = require('blink.cmp')
local capabilities = blink.get_lsp_capabilities()

-- Python LSP 配置（Neovim 0.11+ API）
vim.lsp.config('pyright', {
  capabilities = capabilities,
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = { '.git', 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', 'Pipfile' },
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        diagnosticMode = 'workspace',
        useLibraryCodeForTypes = true,
        typeCheckingMode = 'off',
      },
    },
  },
})
vim.lsp.enable('pyright')

-- 如果你想配置多个 LSP，可以用这种方式批量处理
local lsps = {
  -- {
  --   'pylsp',
  --   {
  --     cmd = { 'pylsp' },
  --     filetypes = { 'python' },
  --     root_markers = { '.git', 'pyproject.toml' },
  --   },
  -- },
  -- {
  --   'ts_ls',
  --   {
  --     cmd = { 'typescript-language-server', '--stdio' },
  --     filetypes = { 'typescript', 'typescriptreact', 'javascript', 'javascriptreact' },
  --     root_markers = { '.git', 'package.json', 'tsconfig.json' },
  --   },
  -- },
  -- {
  --   'rust_analyzer',
  --   {
  --     cmd = { 'rust-analyzer' },
  --     filetypes = { 'rust' },
  --     root_markers = { '.git', 'Cargo.toml' },
  --     settings = {
  --       ['rust-analyzer'] = {},
  --     },
  --   },
  -- },
  -- {
  --   'lua_ls',
  --   {
  --     cmd = { 'lua-language-server' },
  --     filetypes = { 'lua' },
  --     root_markers = { '.git', '.luarc.json', '.luarc.jsonc' },
  --     settings = {
  --       Lua = {
  --         diagnostics = {
  --           globals = { 'vim' },
  --         },
  --       },
  --     },
  --   },
  -- },
}

for _, lsp in ipairs(lsps) do
  local name, config = lsp[1], lsp[2]
  config = vim.tbl_deep_extend('force', config or {}, { capabilities = capabilities })
  vim.lsp.config(name, config)
  vim.lsp.enable(name)
end

-- Global diagnostics mappings
vim.keymap.set('n', 'go', vim.diagnostic.open_float)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist)

-- LSP buffer-local mappings
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(ev)
    vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

    local opts = { buffer = ev.buf }
    vim.keymap.set('n', '<C-j>', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
    vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
    vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
    vim.keymap.set('n', '<space>wl', function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, opts)
    vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set({ 'n', 'v' }, '<space>ca', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', '<space>f', function()
      vim.lsp.buf.format({ async = true })
    end, opts)
  end,
})