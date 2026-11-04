-- Start the copilot server only once we actually type
vim.api.nvim_create_autocmd("InsertEnter", {
  once = true,
  callback = function()
    require("copilot").setup {
      filetypes = { markdown = true },
      suggestion = {
        enabled = true,
        auto_trigger = true,
        debounce = 75,
        keymap = {
          accept = "<M-l>",
          accept_word = "<M-k>",
          next = "<M-]>",
          prev = "<M-[>",
        },
      },
    }
  end,
})
