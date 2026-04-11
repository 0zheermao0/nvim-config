-- =========================================================================
--                            NvimTree 配置
-- =========================================================================

require('nvim-tree').setup {
  -- 不显示 git 状态图标
  git = {
    enable = false
  },
  view = {
    width = 30,
  },
}

-- =========================================================================
--                         NvimTree 行为增强
-- =========================================================================

-- -------------------------------------------------------------------------
-- 解决方案 1: 自动在新标签页中复用 nvim-tree
-- -------------------------------------------------------------------------

local function is_nvim_tree_open()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == 'NvimTree' then
      return true
    end
  end
  return false
end

local nvim_tree_reuse_group = vim.api.nvim_create_augroup('NvimTreeReuse', { clear = true })

vim.api.nvim_create_autocmd('TabNew', {
  group = nvim_tree_reuse_group,
  callback = function()
    if is_nvim_tree_open() then
      vim.schedule(function()
        vim.cmd('NvimTreeFocus')
      end)
    end
  end,
})

-- -------------------------------------------------------------------------
-- 解决方案 2 (最终版): 当最后一个文件窗口关闭时，自动关闭 nvim-tree
-- -------------------------------------------------------------------------

local nvim_tree_autoclose_group = vim.api.nvim_create_augroup('NvimTreeAutoClose', { clear = true })

vim.api.nvim_create_autocmd('WinClosed', {
    group = nvim_tree_autoclose_group,
    pattern = '*', -- 匹配所有关闭的窗口
    callback = function()
        -- 延迟执行，确保所有窗口状态都已经更新完毕
        vim.schedule(function()
            -- 检查当前标签页是否还有 nvim-tree 窗口
            local nvim_tree_win = nil
            for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                if vim.api.nvim_win_is_valid(win) and vim.bo[vim.api.nvim_win_get_buf(win)].filetype == 'NvimTree' then
                    nvim_tree_win = win
                    break
                end
            end
            -- 如果没有 nvim-tree 窗口，就没必要继续了
            if not nvim_tree_win then
                return
            end

            -- 检查当前标签页是否还有其他“普通”窗口
            local normal_win_count = 0
            for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                if vim.api.nvim_win_is_valid(win) and vim.bo[vim.api.nvim_win_get_buf(win)].filetype ~= 'NvimTree' then
                    normal_win_count = normal_win_count + 1
                end
            end

            -- 如果只剩下 nvim-tree 窗口 (normal_win_count 为 0)，就关闭它
            if normal_win_count == 0 then
                -- 确保 nvim-tree 窗口仍然有效再关闭
                if vim.api.nvim_win_is_valid(nvim_tree_win) then
                    vim.cmd('NvimTreeClose')
                end
            end
        end)
    end,
})
