return {
  "stevearc/oil.nvim",
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  lazy = false,
  config = function()
    require("oil").setup({
      default_file_explorer = true,
      view_options = { show_hidden = true },
    })

    -- 在任意 buffer 中按 - 打开当前文件所在目录
    vim.keymap.set("n", "-", require("oil").open, { desc = "Open parent directory" })

    vim.keymap.set("n", "<leader>rs", function()
      local host = vim.fn.input("SSH host (user@host): ")
      if host == "" then return end
      local path = vim.fn.input("Remote path: ", "/")
      require("oil").open("oil-ssh://" .. host .. path)
    end, { desc = "Open remote SSH directory" })
  end,
}
