return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      section_separators = "",
      component_separators = "│",
    },
    sections = {
      lualine_x = {
        {
          require("lazy.status").updates,
          cond = require("lazy.status").has_updates,
          color = { fg = "#ff9e64" },
        },
        { "encoding" },
        { "fileformat" },
        { "filetype" },
      },
    },
    extensions = {
      "lazy",
      "man",
      "mason",
      "oil",
      "quickfix",
      "trouble",
    }
  }
}
