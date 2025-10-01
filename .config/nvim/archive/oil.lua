return {
  "stevearc/oil.nvim",
  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {},
  -- Optional dependencies
  -- dependencies = { { "echasnovski/mini.icons", opts = {} } },
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,
  config = function()
    local oil = require("oil")

    oil.setup({
      default_file_explorer = true,
      delete_to_trash = true,
      skip_confirm_for_simple_edits = true,
      view_options = {
        show_hidden = true,
        natural_order = true,
        -- Function that defines what will *always* be hidden
        is_always_hidden = function(name, bufnr)
          local hidden = {
            ".git",
            "..",
            ".DS_Store",
          }
         return vim.tbl_contains(hidden, name)
        end,
      },
      float = {
        padding = 2,
        max_width = 100,
        max_height = 30,
        border = "solid",
      },
    })

    vim.keymap.set("n", "-", oil.open_float, { desc = "Open parent directory" })    
  end
}
