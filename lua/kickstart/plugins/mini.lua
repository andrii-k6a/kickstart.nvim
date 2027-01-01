-- Collection of various small independent plugins/modules

-- Better Around/Inside textobjects
--
-- Examples:
--  - va)  - [V]isually select [A]round [)]paren
--  - yiNq - [Y]ank [I]nside [N]ext [Q]uote
--  - ci'  - [C]hange [I]nside [']quote
require('mini.ai').setup {
  -- NOTE: Avoids conflicts with Neovim built-in mappings (see `:help treesitter-incremental-selection`, `:help al` and `:help il`)
  -- For a more ergonomic mini.ai experience, consider remapping the Neovim mappings instead (see
  -- `:help MiniAi-default-an-in` and `:help MiniAi-default-al-il`)
  mappings = {
    around_next = 'aN',
    inside_next = 'iN',
    around_last = 'aL',
    inside_last = 'iL',
  },
  n_lines = 500,
}

-- Add/delete/replace surroundings (brackets, quotes, etc.)
--
-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
-- - sd'   - [S]urround [D]elete [']quotes
-- - sr)'  - [S]urround [R]eplace [)] [']
require('mini.surround').setup()

-- If a Nerd Font is available, load the icons module for pretty icons across plugins.
if vim.g.have_nerd_font then
  require('mini.icons').setup()
  -- Back-compat for plugins that still expect `nvim-web-devicons` (telescope, lualine, neo-tree)
  MiniIcons.mock_nvim_web_devicons()
end

-- Using lualine instead of mini.statusline
-- -- Simple and easy statusline.
-- --  You could remove this setup call if you don't like it,
-- --  and try some other statusline plugin
-- local statusline = require 'mini.statusline'
-- -- set use_icons to true if you have a Nerd Font
-- statusline.setup { use_icons = vim.g.have_nerd_font }
--
-- -- You can configure sections in the statusline by overriding their
-- -- default behavior. For example, here we set the section for
-- -- cursor location to LINE:COLUMN
-- ---@diagnostic disable-next-line: duplicate-set-field
-- statusline.section_location = function()
--   return '%2l:%-2v'
-- end

-- ... and there is more!
--  Check out: https://github.com/nvim-mini/mini.nvim
