local prettier = { "prettierd", "prettier", stop_after_first = true }
require("conform").setup {
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_format" },
    markdown = prettier,
    ["markdown.mdx"] = prettier,
    javascript = prettier,
    javascriptreact = prettier,
    typescript = prettier,
    typescriptreact = prettier,
  },
  default_format_opts = {
    lsp_format = "fallback",
  },
}
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
vim.keymap.set("n", "<leader>cn", "<cmd>ConformInfo<cr>", { desc = "Conform Info" })
