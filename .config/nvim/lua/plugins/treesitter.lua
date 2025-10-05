return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  lazy = false,
  build = ":TSUpdate",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = {
        "c",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "markdown",
        "markdown_inline",
        "gitignore",
        "git_config",
        "tmux",
      },
      highlight = { enable = true },
      indent = { enable = true },
      autotag = { enable = true },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<C-x>", -- set to `false` to disable one of the mappings
          node_incremental = "<C-x>",
          scope_incremental = "<C-s>",
          node_decremental = "<bs>",
        },
      },
    })
  end,
  -- TODO: Add text object module
}
