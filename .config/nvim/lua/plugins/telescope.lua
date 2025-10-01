return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.8",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  config = function()
    local telescope = require("telescope")
    local actions = require("telescope.actions")
    local builtin = require('telescope.builtin')

    telescope.setup({
      defaults = {
        mappings = {
         i = {
            ["<esc>"] = actions.close, -- close prompt
            ["<c-k>"] = actions.preview_scrolling_up,
            ["<c-j>"] = actions.preview_scrolling_down,
            ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
            ["<c-d>"] = actions.delete_buffer,
            ["<C-u>"] = false,

          },
        },
      }
    })

    telescope.load_extension("fzf")

    -- set keymaps
    vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
    vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
    vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
    vim.keymap.set('n', '<leader>fc', builtin.grep_string, { desc = 'Telescope grep string' })
    vim.keymap.set('n', '<leader>fr', builtin.oldfiles, { desc = 'Telescope old files' })
    vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
    vim.keymap.set('n', '<leader>ft', '<cmd>TodoTelescope<CR>', { desc = 'Telescope find todos' })
  end,
}
