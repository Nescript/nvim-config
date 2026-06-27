-- 必须在任何插件加载前禁用 netrw，否则 netrw 会抢先注册 oil-ssh:// 处理器
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- bootstrap lazy.nvim, LazyVim and your plugins
-- import = "plugins"
require("config.lazy")
