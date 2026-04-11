require("bufferline").setup{
  options = {
    -- 将模式设置为 'tabs'
    -- 这会让 bufferline 的行为和 VIM 的原生 tab 完全一致
	-- 保持你想要的标签页模式
    mode = "tabs",

    -- [[ 核心解决方案 ]]
    -- 自定义过滤器，排除 nvim-tree 和其他特殊缓冲区
    custom_filter = function(buf_number, buf_list)
      -- 获取缓冲区的类型和文件类型
      local buf_type = vim.bo[buf_number].buftype
      local file_type = vim.bo[buf_number].filetype

      -- 排除 nvim-tree
      if file_type == "NvimTree" then
        return false
      end
      
      -- 排除终端等特殊缓冲区
      if buf_type == "terminal" or buf_type == "quickfix" then
        return false
      end

      -- 如果以上条件都不满足，则显示该缓冲区
      return true
    end,
    -- 为了美观，可以加上一些其他配置
    -- 让 nvim-tree 和 bufferline 之间有分割线
    separator_style = "thick", -- "thin", "slant", "slope", "thick"
    
    -- 当只有一个 tab 时，自动隐藏 bufferline
    -- always_show_bufferline = false,
    
    -- 左侧偏移，为 nvim-tree 留出空间
    offsets = {
      {
        filetype = "NvimTree",
        text = "File Explorer",
        text_align = "left",
        separator = true
      }
    },
    
    -- 之前提到的高亮配置，依然推荐保留，用于区分 buffer
    highlights = {
        background = {
            strikethrough = true,
        },
        buffer_selected = {
            bold = true,
            italic = false,
        },
    },
  }
}
