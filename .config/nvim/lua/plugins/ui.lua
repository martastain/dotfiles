require("todo-comments").setup {}
require("trouble").setup {}

local map = function(lhs, cmd, desc) vim.keymap.set("n", lhs, "<cmd>Trouble " .. cmd .. "<cr>", { desc = desc }) end
map("<leader>xx", "diagnostics toggle", "Diagnostics (Trouble)")
map("<leader>xX", "diagnostics toggle filter.buf=0", "Buffer Diagnostics (Trouble)")
map("<leader>cs", "symbols toggle focus=false", "Symbols (Trouble)")
map("<leader>cl", "lsp toggle focus=false win.position=right", "LSP Definitions / references / ... (Trouble)")
map("<leader>xL", "loclist toggle", "Location List (Trouble)")
map("<leader>xQ", "qflist toggle", "Quickfix List (Trouble)")

require("noice").setup {
  cmdline = {
    enabled = true,
    view = "cmdline",
  },
  routes = {
    {
      filter = {
        event = "lsp",
        kind = "progress",
        cond = function(msg)
          local client = vim.tbl_get(msg, "opts", "progress", "client")
          return client == "pyright"
        end,
      },
      opts = { skip = true },
    },
  },
}

require("which-key").setup {
  preset = vim.g.which_key_preset or "helix",
  win = vim.g.which_key_window or {
    width = { min = 30, max = 60 },
    height = { min = 4, max = 0.85 },
  },
  spec = {
    {
      mode = { "n", "v" },
      { "<leader><tab>", group = "tabs" },
      { "<leader>b", group = "buffer" },
      { "<leader>c", group = "code" },
      { "<leader>d", group = "debug" },
      { "<leader>f", group = "file/find" },
      { "<leader>g", group = "git" },
      { "<leader>gh", group = "hunks" },
      { "<leader>lsp", group = "lsp" },
      { "<leader>q", group = "quit/session" },
      { "<leader>r", group = "refactoring", icon = "" },
      { "<leader>s", group = "search" },
      { "<leader>t", group = "toggle" },
      { "<leader>u", group = "ui", icon = { icon = "󰙵 ", color = "cyan" } },
      { "<leader>w", group = "windows" },
      { "<leader>x", group = "diagnostics/quickfix", icon = { icon = "󱖫 ", color = "green" } },
      { "[", group = "prev" },
      { "]", group = "next" },
      { "g", group = "goto" },
      { "gs", group = "surround" },
      { "z", group = "fold" },
    },
  },
}
vim.keymap.set("n", "<leader>?", function() require("which-key").show { global = false } end, { desc = "Buffer Keymaps (which-key)" })
