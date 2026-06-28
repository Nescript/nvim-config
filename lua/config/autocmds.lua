-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Fix auto_create_dir to skip URIs with hyphens in scheme (e.g. oil-ssh://)
-- Upstream regex ^%w%w+:[\\/][\\/] doesn't match schemes with hyphens
-- https://github.com/LazyVim/LazyVim/issues/new
vim.api.nvim_create_augroup("lazyvim_auto_create_dir", { clear = true })
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
  group = vim.api.nvim_create_augroup("lazyvim_auto_create_dir", { clear = false }),
  callback = function(event)
    if event.match:match("^[%w][%w+-]*:[\\/][\\/]") then
      return
    end
    local file = vim.uv.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
})
