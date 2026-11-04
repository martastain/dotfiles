require("ts-error-translator").setup()
require("typecheck").setup { debug = true }
vim.keymap.set("n", "<leader>ck", "<cmd>Typecheck<cr>", { desc = "Run Type Check" })
