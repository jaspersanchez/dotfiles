return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local function my_on_attach(bufnr)
      local api = require("nvim-tree.api")

      local function opts(desc)
        return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
      end

      api.config.mappings.default_on_attach(bufnr)

      -- remove a default
      vim.keymap.del("n", "<2-LeftMouse>", { buffer = bufnr })
      vim.keymap.del("n", "<2-RightMouse>", { buffer = bufnr })

      -- override a default
      vim.keymap.set("n", "O", api.node.run.system, opts("Open: In Finder"))
      -- add your mappings
      vim.keymap.set("n", "?", api.tree.toggle_help, opts("Help"))
    end
    -- disable netrw at the very start of your init.lua
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
    -- optionally enable 24-bit colour
    vim.opt.termguicolors = true

    -- setup with some options
    require("nvim-tree").setup({
      on_attach = my_on_attach,


      sort = {
        sorter = "case_sensitive",
      },
      view = {
        width = 35,
        relativenumber = true,
      },
      hijack_cursor = true,
      renderer = {
        root_folder_label = false,
        group_empty = true,
        indent_markers = {
          enable = true,
        },
        icons = {
          show = {
            folder_arrow = false,
          },
        },
      },
      filters = {
        custom = { ".DS_Store" },
      },
      actions = {
        open_file = {
          window_picker = {
            enable = false,
          },
          quit_on_open = true,
        },
      },
      system_open = {
        cmd = "open",
        args = { "-R" },
      },
      git = {
        ignore = false
      }
    })

    -- set keymaps
    local keymap = vim.keymap
    keymap.set("n", "<leader>ee", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
    keymap.set("n", "<leader>ef", "<cmd>NvimTreeFindFileToggle<CR>", { desc = "Toggle file explorer on current file" })
    keymap.set("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", { desc = "Refresh file explorer" })

    -- set indent marker color to white
    vim.api.nvim_set_hl(0, "NvimTreeIndentMarker", { fg = "#ffffff" })
  end,
}
