return {
  "rmagatti/auto-session",
  lazy = false,

  keys = {
    { "<leader>wr", "<cmd>AutoSession restore<CR>", desc = "Restore session" },
    { "<leader>ws", "<cmd>AutoSession save<CR>", desc = "Save session" },
    { "<leader>we", "<cmd>AutoSession search<CR>", desc = "Session search" },
  },

  ---enables autocomplete for opts
  ---@module "auto-session"
  ---@type AutoSession.Config
  opts = {
    suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "~/Documents", "~/Dev", "~/Desktop", "/" },
    auto_restore_enabled = false,
  },
}
