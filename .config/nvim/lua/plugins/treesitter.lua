-- tree-sitter CLI must be installed system-wide
require("tree-sitter-manager").setup {
  -- Installed at startup if missing (c, lua, markdown, vim, vimdoc, query ship with Neovim)
  ensure_installed = {
    "bash",
    "css",
    "diff",
    "dockerfile",
    "git_rebase",
    "gitcommit",
    "gitignore",
    "html",
    "ini",
    "javascript",
    "jsdoc",
    "json",
    "json5",
    "make",
    "python",
    "regex",
    "scss",
    "sql",
    "toml",
    "tsx",
    "typescript",
    "xml",
    "yaml",
  },
  -- Anything not listed above gets installed the first time its filetype is opened
  auto_install = true,
  -- ...except the ones Neovim already bundles
  noauto_install = { "c", "lua", "markdown", "markdown_inline", "query", "vim", "vimdoc" },
  -- Other defaults:
  -- border = nil, -- border style for the window (e.g. "rounded", "single"), if nil, use 'winborder'
  -- highlight = true, -- treesitter highlighting is enabled by default
  -- languages = {}, -- override or add new parser sources
  -- parser_dir = vim.fn.stdpath("data") .. "/site/parser",
  -- query_dir = vim.fn.stdpath("data") .. "/site/queries",
}
