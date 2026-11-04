require("blink.cmp").setup {
  -- 'enter' for enter to accept. All presets have:
  -- C-space: Open menu or open docs if already open
  -- C-n/C-p or Up/Down: Select next/previous item
  -- C-e: Hide menu
  -- C-k: Toggle signature help (if signature.enabled = true)
  keymap = { preset = "enter" },
  completion = {
    documentation = {
      auto_show = true,
    },
    menu = {
      border = "rounded",
      winhighlight = "Normal:BlinkCmpDoc,FloatBorder:BlinkCmpDocBorder,CursorLine:BlinkCmpDocCursorLine,Search:None",
    },
  },
  -- Snippets are annoying
  snippets = {},
  signature = { enabled = true },
  sources = { default = { "lsp", "path", "buffer" } },
  cmdline = { enabled = false },
}
