local fzflua = require "fzf-lua"
fzflua.register_ui_select() -- register fzflua as vim.ui.select
fzflua.setup {
  previewers = {
    builtin = {
      extensions = {
        ["png"] = { "chafa" },
        ["jpg"] = { "chafa" },
      },
    },
  },
  fzf_opts = {
    ["--cycle"] = false,
  },
  files = {
    cwd_prompt = false,
  },
  buffers = {
    cwd_prompt = false,
  },
}

local map = function(lhs, cmd, desc) vim.keymap.set("n", lhs, "<cmd>FzfLua " .. cmd .. "<CR>", { desc = desc }) end
map("<leader>sk", "keymaps", "Search [k]eymaps")
map("<leader>sm", "marks", "Search [m]arks")
map("<leader>sM", "manpages", "Search [M]an-pages")
map("<leader>sh", "helptags", "Search [H]elptags")
map("<leader>sd", "diagnostics_document", "Search [d]iagnostics")
map("<leader>sw", "grep_cWord", "Search current [w]ord")
map("<leader>f.", "oldfiles", "Search oldfiles")
-- Muscle memory bindings
map("<leader>ff", "files", "Find files")
map("<leader>fw", "live_grep_native", "Grep project")
map("<leader>/", "blines", "FuzzyFind [b]uffer")
map("<leader>,", "buffers", "Search buffers")
map("<leader><space>", "resume", "Search [R]esume")
-- VSCode like
map("<C-p>", "files", "Find files")
map("<C-S-p>", "commands", "Search commands")
