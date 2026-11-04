require("refactoring").setup { show_success_message = true }

-- These return operator keys, so in normal mode follow with a textobject (e.g. <leader>reip)
local map = function(mode, lhs, fn, desc) vim.keymap.set(mode, lhs, fn, { desc = desc, expr = true }) end
local r = function(name) return function() return require("refactoring")[name]() end end
local d = function(name, loc, suffix)
  return function() return require("refactoring.debug")[name] { output_location = loc } .. (suffix or "") end
end

vim.keymap.set({ "n", "x" }, "<leader>rm", function() require("refactoring").select_refactor() end, { desc = "Refactoring Menu" })
map({ "n", "x" }, "<leader>re", r "extract_func", "Extract function")
map({ "n", "x" }, "<leader>rf", r "extract_func_to_file", "Extract function to file")
map({ "n", "x" }, "<leader>rv", r "extract_var", "Extract variable")
map({ "n", "x" }, "<leader>ri", r "inline_var", "Inline variable")
map({ "n", "x" }, "<leader>rI", r "inline_func", "Inline function")
-- Debug print
map("n", "<leader>dv", d("print_var", "below", "iw"), "Print variable below")
map("x", "<leader>dv", d("print_var", "below"), "Print variable below")
map("n", "<leader>dV", d("print_var", "above", "iw"), "Print variable above")
map("x", "<leader>dV", d("print_var", "above"), "Print variable above")
-- cleanup is an operator too; run it over the whole buffer
map("n", "<leader>dc", function() return "gg" .. require("refactoring.debug").cleanup { restore_view = true } .. "G" end, "Clear debug prints")
