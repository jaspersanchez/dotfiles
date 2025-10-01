return {
  "goolord/alpha-nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "nvim-lua/plenary.nvim",
  },
  config = function ()
    local alpha = require("alpha")
    local theta = require("alpha.themes.theta")
    local dashboard = require("alpha.themes.dashboard")

    theta.buttons.val = {
      dashboard.button("e", "  New file", "<cmd>ene<CR>"),
      dashboard.button("SPC ff", "󰈞  Find file"),
      dashboard.button("SPC ft", "󱘢  Find todos"),
      dashboard.button("SPC we", "󰨭  Find session"),
      dashboard.button("SPC wr", "󰙰  Restore session"),
      dashboard.button("SPC ee", "󰝰  File explorer"),
      dashboard.button("SPC fg", "󰊄  Live grep"),
      dashboard.button("c", "  Configuration", "<cmd>cd " .. vim.fn.stdpath("config") .. "<CR>"),
      dashboard.button("u", "  Update plugins", "<cmd>Lazy sync<CR>"),
      dashboard.button("q", "󰅚  Quit", "<cmd>qa<CR>"),
    }

    alpha.setup(theta.config)
  end
};
