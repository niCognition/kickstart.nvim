-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })
vim.keymap.set('n', '<leader>e', '<Cmd>Neotree filesystem<CR>', { desc = 'Open file [E]xplorer', silent = true })

require('neo-tree').setup {
  default_component_configs = {
    icon = {
      -- Take file and folder icons from mini.icons instead of neo-tree's own
      provider = function(icon, node)
        local category = node.type == 'directory' and 'directory' or node.type == 'file' and 'file'
        if category then
          icon.text, icon.highlight = require('mini.icons').get(category, node.name)
        end
      end,
    },
  },
  filesystem = {
    window = {
      mappings = {
        ['\\'] = 'close_window',
      },
    },
  },
}
