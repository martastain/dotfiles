-- Shows indentation levels with thin vertical lines
require("ibl").setup {
  indent = {
    char = "▏",
  },
  whitespace = {
    remove_blankline_trail = false,
  },
  scope = { enabled = false },
}
