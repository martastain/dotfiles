local Ts = require "utils.typescript"
-- TypeScript 7 ships its language server inside the compiler: `tsc --lsp --stdio`
-- NOTE: npm install -g typescript   (>= 7)
-- Projects still on TypeScript < 7 are handled by lsp/ts_ls.lua instead
return {
  cmd = function(dispatchers, config)
    local tsc = Ts.tsc(config.root_dir)
    return vim.lsp.rpc.start({ tsc, "--lsp", "--stdio" }, dispatchers, { cwd = config.root_dir })
  end,
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  root_dir = Ts.root_dir "tsgo",
}
