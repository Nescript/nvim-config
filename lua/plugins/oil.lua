return {
  "stevearc/oil.nvim",
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  lazy = false,
  config = function()
    require("oil").setup({
      default_file_explorer = true,
      skip_confirm_for_simple_edits = true,
      preview_win = {
        -- 当光标移动时，是否自动更新预览窗口的内容
        update_on_cursor_moved = true,
        -- 如何打开预览窗口："load" | "scratch" | "fast_scratch"
        preview_method = "fast_scratch",
        -- 该函数返回 true 时将禁用文件的预览（例如用于避免卡顿）
        disable_preview = function(filename)
          return false
        end,
        -- 适用于预览窗口缓冲区的窗口局部变量选项watch_for_changes = false,
        win_options = {},
      },
      watch_for_changes = true,
      ["<CR>"] = { "actions.select", opts = { horizontal = true } },
      view_options = { show_hidden = true },
    })

    -- 在任意 buffer 中按 - 打开当前文件所在目录
    vim.keymap.set("n", "-", require("oil").open, { desc = "Open parent directory" })

    vim.keymap.set("n", "<leader>rs", function()
      local host = vim.fn.input("SSH host (user@host): ")
      if host == "" then
        return
      end
      local path = vim.fn.input("Remote path: ", "/")
      require("oil").open("oil-ssh://" .. host .. path)
    end, { desc = "Open remote SSH directory" })
  end,
}
