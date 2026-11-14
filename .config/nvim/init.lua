require "config.options"
require "config.autocmds"

vim.opt.termguicolors = true

local gh = function(repo) return "https://github.com/" .. repo end

-- Install/update: :lua vim.pack.update()   Remove: :lua vim.pack.del { "name" }
vim.pack.add {
  gh "nvim-lua/plenary.nvim",
  gh "nvim-tree/nvim-web-devicons",
  gh "MunifTanjim/nui.nvim",
  gh "lewis6991/async.nvim",
  { src = gh "catppuccin/nvim",             name = "catppuccin" },
  { src = gh "akinsho/bufferline.nvim",     version = vim.version.range "*" },
  { src = gh "saghen/blink.cmp",            version = vim.version.range "1" },
  { src = gh "nvim-neo-tree/neo-tree.nvim", version = "v3.x" },
  gh "max397574/better-escape.nvim",
  gh "NvChad/nvim-colorizer.lua",
  gh "stevearc/conform.nvim",
  gh "zbirenbaum/copilot.lua",
  gh "ibhagwan/fzf-lua",
  gh "lewis6991/gitsigns.nvim",
  gh "MagicDuck/grug-far.nvim",
  gh "lukas-reineke/indent-blankline.nvim",
  gh "folke/lazydev.nvim",
  gh "nvim-lualine/lualine.nvim",
  gh "mfussenegger/nvim-lint",
  gh "stevearc/oil.nvim",
  gh "ThePrimeagen/refactoring.nvim",
  gh "romus204/tree-sitter-manager.nvim",
  gh "dmmulroy/ts-error-translator.nvim",
  gh "jellydn/typecheck.nvim",
  gh "folke/todo-comments.nvim",
  gh "folke/trouble.nvim",
  gh "folke/noice.nvim",
  gh "folke/which-key.nvim",
  gh "mg979/vim-visual-multi",
}

-- Order matters: colorscheme before lualine/bufferline (they read highlights at setup)
for _, name in ipairs {
  "catppuccin",
  "better-escape",
  "bufferline",
  "coding",
  "colorizer",
  "conform",
  "copilot",
  "fzf-lua",
  "gitsigns",
  "grug-far",
  "indent-blankline",
  "lualine",
  "neo-tree",
  "nvim-lint",
  "oil",
  "refactoring",
  "treesitter",
  "ui",
  "visualmulti",
  "lua",
  "typescript",
} do
  require("plugins." .. name)
end

require "config.keymaps"

vim.lsp.enable {
  "cssls",
  "eslint",
  "html",
  "json",
  "lua_ls",
  "pyright",
  "ruff",
  "tailwindcss",
  "ts_ls",
}


if vim.env.SSH_TTY then
  local osc52 = require('vim.ui.clipboard.osc52')
  vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
      ['+'] = osc52.copy('+'),
      ['*'] = osc52.copy('*'),
    },
    paste = {
      ['+'] = osc52.paste('+'),
      ['*'] = osc52.paste('*'),
    },
  }
end

if vim.env.SSH_TTY then
  local osc52 = require('vim.ui.clipboard.osc52')
  vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
      ['+'] = osc52.copy('+'),
      ['*'] = osc52.copy('*'),
    },
    paste = {
      ['+'] = osc52.paste('+'),
      ['*'] = osc52.paste('*'),
    },
  }
end

vim.opt.clipboard = 'unnamedplus' -- if you use it
