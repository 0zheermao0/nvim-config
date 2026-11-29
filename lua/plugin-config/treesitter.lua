local ts = require("nvim-treesitter")
ts.setup({})

local available = {}
for _, lang in ipairs(ts.get_available()) do
  available[lang] = true
end
local pending = {}

local function eligible(buf)
  local name = vim.api.nvim_buf_get_name(buf)
  local stat = name ~= "" and vim.uv.fs_stat(name) or nil
  return vim.bo[buf].buftype == "" and (not stat or stat.size <= 100 * 1024)
end

local function start(buf, lang)
  local ok, loaded = pcall(vim.treesitter.language.add, lang)
  if ok and loaded then
    vim.treesitter.start(buf, lang)
    return true
  end
  return false
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("JoeyTreesitter", { clear = true }),
  callback = function(ev)
    local buf, ft = ev.buf, ev.match
    if not eligible(buf) then return end
    local lang = vim.treesitter.language.get_lang(ft)
    if not lang or start(buf, lang) then return end
    if not available[lang] or lang == "javascript" then return end
    if pending[lang] then
      pending[lang][buf] = ft
      return
    end
    pending[lang] = { [buf] = ft }
    ts.install({ lang }):await(function()
      local buffers = pending[lang]
      pending[lang] = nil
      vim.schedule(function()
        for target, filetype in pairs(buffers) do
          if vim.api.nvim_buf_is_loaded(target)
            and vim.bo[target].filetype == filetype and eligible(target) then
            start(target, lang)
          end
        end
      end)
    end)
  end,
})
