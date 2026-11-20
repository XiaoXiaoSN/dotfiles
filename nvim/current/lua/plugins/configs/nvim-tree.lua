local utils = require('core.utils')
local nvimtree = utils.require('nvim-tree')

local TREE_WIDTH_MIN = 15
local TREE_WIDTH_MAX = 50
local TREE_WIDTH_RATIO = 0.28

local function tree_width()
  local columns = vim.o.columns
  local scaled_width = math.floor(columns * TREE_WIDTH_RATIO)
  return math.min(columns, TREE_WIDTH_MAX, math.max(TREE_WIDTH_MIN, scaled_width))
end

-- reference: https://github.com/nvim-tree/nvim-tree.lua/blob/master/doc/nvim-tree-lua.txt
nvimtree.setup({
  sort = {
    -- Can be one of `"name"`, `"case_sensitive"`, `"modification_time"`, `"extension"`, `"suffix"`, `"filetype"` or a function.
    sorter = 'case_sensitive',
  },
  filters = {
    dotfiles = false, -- show hidden files
    custom = {
      '^.DS_Store$',
      '^.direnv$',
      '^.git$',
      '^.idea$',
      '^.null-ls_',
    },
    exclude = {},
  },
  auto_reload_on_write = true,
  disable_netrw = true,
  hijack_netrw = true,
  hijack_cursor = true,
  hijack_unnamed_buffer_when_opening = false,
  update_cwd = true,
  update_focused_file = {
    enable = true,
    update_cwd = false,
  },
  tab = {
    sync = {
      open = true,
    },
  },
  view = {
    side = 'left',
    width = tree_width,
    preserve_window_proportions = true,
    number = false,
  },
  git = {
    enable = true,
    ignore = false,
  },
  filesystem_watchers = {
    enable = true,
  },
  actions = {
    open_file = {
      resize_window = true,
    },
  },
  renderer = {
    add_trailing = false,
    group_empty = true, -- default: false
    highlight_git = false,
    highlight_opened_files = 'all', -- *none, icon, name, all

    indent_markers = {
      enable = false,
    },

    icons = {
      show = {
        file = true,
        folder = true,
        folder_arrow = true,
        git = false,
      },
      glyphs = {
        default = '',
        symlink = '',
        folder = {
          default = '',
          empty = '',
          empty_open = '',
          open = '',
          symlink = '',
          symlink_open = '',
          arrow_open = '',
          arrow_closed = '',
        },
        git = {
          unstaged = '✗',
          staged = '✓',
          unmerged = '',
          renamed = '➜',
          untracked = '★',
          deleted = '',
          ignored = '◌',
        },
      },
    },
  },
})

----------------------------------------
-- Key Mappings
----------------------------------------
vim.keymap.set('', '<C-b>', '<cmd>NvimTreeToggle<CR>')
vim.keymap.set('', '<M-b>', '<cmd>NvimTreeToggle<CR>')
vim.keymap.set('', '<leader>e', '<cmd>NvimTreeToggle<CR>')
vim.keymap.set('', 'zz', '<cmd>NvimTreeFocus<CR>')
