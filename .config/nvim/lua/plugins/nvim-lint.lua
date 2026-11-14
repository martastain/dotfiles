-- ESLint diagnostics come from the eslint language server (lsp/eslint.lua)
local lint = require "lint"
lint.linters_by_ft = {
  javascript = { "oxlint" },
  typescript = { "oxlint" },
  javascriptreact = { "oxlint" },
  typescriptreact = { "oxlint" },
}

vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
  group = vim.api.nvim_create_augroup("my_nvim_lint", { clear = true }),
  callback = function(event)
    -- Scheduled because on BufReadPost the filetype is not detected yet
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(event.buf) or vim.api.nvim_get_current_buf() ~= event.buf then
        return
      end
      -- Skip linters that are not installed, try_lint would throw on them
      for _, name in ipairs(lint.linters_by_ft[vim.bo[event.buf].filetype] or {}) do
        if vim.fn.executable(name) == 1 then
          lint.try_lint(name)
        end
      end
    end)
  end,
})
