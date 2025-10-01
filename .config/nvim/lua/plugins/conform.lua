return {
  'stevearc/conform.nvim',
  opts = {},
  config = function()
    local conform = require("conform")

    conform.setup({
      formatters_by_ft = {
        lua = { "stylua" }
      },
      format_on_save = {
        -- These options will be passed to conform.format()
        timeout_ms = 500,
        lsp_format = "fallback",
      },
    })

    vim.keymap.set({ "n", "v" }, "<leader>mp", function()
      conform.format({
        timeout_ms = 500,
        lsp_format = "fallback",
      })
    end, { desc = "Format range (in visual mode)" })
  end
}
