-- Picks the TypeScript language server per project:
--   project has typescript < 7 in node_modules  -> ts_ls (needs tsserver, which TS 7 no longer ships)
--   project has typescript >= 7, or none at all -> tsgo (`tsc --lsp --stdio`, built into TS 7)
local M = {}

local root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" }

--- Directory of the nearest node_modules/typescript and its major version
---@param start string|nil directory to search upward from
---@return string|nil dir, integer|nil major
function M.local_typescript(start)
  if not start or start == "" then
    return nil, nil
  end
  local pkg = vim.fs.find("node_modules/typescript/package.json", { path = start, upward = true })[1]
  if not pkg then
    return nil, nil
  end
  local ok, json = pcall(function() return vim.json.decode(table.concat(vim.fn.readfile(pkg), "\n")) end)
  local major = ok and type(json.version) == "string" and tonumber(json.version:match "^(%d+)") or nil
  return vim.fs.dirname(pkg), major
end

--- root_dir for vim.lsp.config that only activates the server matching the project's TypeScript
---@param server "ts_ls"|"tsgo"
function M.root_dir(server)
  return function(bufnr, on_dir)
    local _, major = M.local_typescript(vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
    local legacy = major ~= nil and major < 7
    if (server == "ts_ls") ~= legacy then
      return
    end
    local root = vim.fs.root(bufnr, root_markers)
    -- ts_ls cannot run without a project; tsgo also handles loose files
    if root or server == "tsgo" then
      on_dir(root)
    end
  end
end

--- `tsc` to run as language server: the project's own (>= 7) if present, else the global one
---@param root_dir string|nil
function M.tsc(root_dir)
  local dir, major = M.local_typescript(root_dir)
  if dir and major and major >= 7 then
    local bin = vim.fs.joinpath(dir, "bin", "tsc")
    if vim.fn.executable(bin) == 1 then
      return bin
    end
  end
  return "tsc"
end

return M
