require("ts-error-translator").setup { servers = { "ts_ls", "tsgo" } }
require("typecheck").setup {}
vim.keymap.set("n", "<leader>ck", "<cmd>Typecheck<cr>", { desc = "Run Type Check" })
