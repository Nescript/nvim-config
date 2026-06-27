return {
  "folke/which-key.nvim",
  opts = {
    spec = {
      -- 给 <C-w> 这个已有子映射的前缀加上中文分组名
      { "<C-w>", group = "窗口", icon = "󱂬", mode = "n" },
      -- 让常用的单键 Ctrl 绑定在 popup 中有可读的分类标签
      { "<C-h>", desc = "←左窗口",  icon = "", mode = "n" },
      { "<C-j>", desc = "↓下窗口",  icon = "", mode = "n" },
      { "<C-k>", desc = "↑上窗口",  icon = "", mode = "n" },
      { "<C-l>", desc = "→右窗口",  icon = "", mode = "n" },
      { "<C-s>", desc = "保存",      icon = "󰆓", mode = { "n", "i", "v" } },
    },
  },
  keys = {
    -- <C-Space> 作为"Ctrl 查询键"：弹出当前模式全部快捷键一览
    -- 效果等同于 Space 的 which-key 触发，但展示所有根级映射
    {
      "<C-Space>",
      function() require("which-key").show({ mode = "n" }) end,
      mode = "n",
      desc = "显示全部快捷键",
    },
  },
}
