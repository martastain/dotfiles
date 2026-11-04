local lint = require "lint"
lint.linters_by_ft = {
  javascript = { "oxlint", "eslint_d" },
  typescript = { "oxlint", "eslint_d" },
  javascriptreact = { "oxlint", "eslint_d" },
  typescriptreact = { "oxlint", "eslint_d" },
}

-- Ignore issue with missing eslint config file
lint.linters.eslint_d = require("lint.util").wrap(lint.linters.eslint_d, function(diagnostic)
  if diagnostic.message:find "Error: Could not find config file" then
    return nil
  end
  return diagnostic
end)

vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
  callback = function()
    local names = lint._resolve_linter_by_ft(vim.bo.filetype)

    -- Create a copy of the names table to avoid modifying the original.
    names = vim.list_extend({}, names)

    -- Add fallback linters.
    if #names == 0 then
      vim.list_extend(names, lint.linters_by_ft["_"] or {})
    end

    -- Add global linters.
    vim.list_extend(names, lint.linters_by_ft["*"] or {})

    -- Check the if the linter is available, otherwise it will throw an error.
    for _, name in ipairs(names) do
      if vim.fn.executable(name) == 0 then
        vim.notify("Linter " .. name .. " is not available", vim.log.levels.INFO)
        return
      end
      lint.try_lint(name)
    end
  end,
})
