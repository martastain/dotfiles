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
-- Formats with the formatters above, falling back to the LSP when none is configured
local format = function() require("conform").format { async = true } end
vim.keymap.set({ "n", "x" }, "<leader>lf", format, { desc = "Format (Conform)" })
vim.keymap.set("n", "<leader>cn", "<cmd>ConformInfo<cr>", { desc = "Conform Info" })
