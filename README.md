# nvim-config

我的 Neovim 配置，基于 [LazyVim](https://github.com/LazyVim/LazyVim) 搭建。

## 特点

- 基于 LazyVim 框架
- oil.nvim 替代 netrw 作为文件管理器
- SSH 远程文件编辑（oil-ssh://）
- 自定义快捷键和自动命令

## 安装

```bash
# 备份现有配置
mv ~/.config/nvim ~/.config/nvim.bak

# 克隆配置
git clone git@github.com:Nescript/nvim-config.git ~/.config/nvim

# 启动 Neovim，lazy.nvim 会自动安装插件
nvim
```
