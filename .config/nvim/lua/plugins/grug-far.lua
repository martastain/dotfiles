-- Grug Far: A powerful search and replace plugin for Neovim
require("grug-far").setup { headerMaxWidth = 80 }

vim.keymap.set({ "n", "v" }, "<leader>sr", function()
  local ext = vim.bo.buftype == "" and vim.fn.expand "%:e"
  require("grug-far").open {
    transient = true,
    prefills = {
      filesFilter = ext and ext ~= "" and "*." .. ext or nil,
    },
  }
end, { desc = "Search and Replace" })
