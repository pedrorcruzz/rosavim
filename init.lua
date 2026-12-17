vim.loader.enable()

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Silence the dot-call `client.*` deprecations (yazi.nvim and others still call
-- client.supports_method/request_sync/notify; this config uses `client:` only)
do
  local original = vim.deprecate
  ---@diagnostic disable-next-line: duplicate-set-field
  vim.deprecate = function(name, ...)
    if type(name) == 'string' and name:sub(1, 7) == 'client.' then
      return
    end
    return original(name, ...)
  end
end

require 'rosavim'
require 'rosavim.config.keybinds'
require 'rosavim.config.autocmds'
require 'rosavim.config.options'
require 'rosavim.config.ui2'
require 'rosavim.config.filetypes'
require 'rosavim.lsp.lsp-handlers'

local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
end
vim.opt.rtp:prepend(lazypath)

-- Some plugins call get_node_text on nodes from parsers this distro does not
-- ship (bundled-parsers-only policy) and would error; swallow that into an
-- empty string. Remove if the no-extra-parsers policy ever changes.
do
  local original = vim.treesitter.get_node_text
  ---@diagnostic disable-next-line: duplicate-set-field
  vim.treesitter.get_node_text = function(node, source, opts)
    local ok, result = pcall(original, node, source, opts)
    if ok then
      return result
    end
    return ''
  end
end

require('lazy').setup({

  { import = 'rosavim.plugins.env.lsp' },
  { import = 'rosavim.plugins.env' },
  { import = 'rosavim.plugins.language' },
  { import = 'rosavim.plugins.ui' },
  { import = 'rosavim.plugins.ui.colorschemes' },
  { import = 'rosavim.plugins.coding' },
  { import = 'rosavim.plugins.editor' },
  { import = 'rosavim.plugins.ai' },
  { import = 'rosavim.plugins.test' },
}, {
  performance = {
    rtp = {
      disabled_plugins = {
        'gzip',
        'matchit',
        'netrwPlugin',
        'tarPlugin',
        'tohtml',
        'tutor',
        'zip',
        'dir',
      },
    },
  },
  ui = {
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})
