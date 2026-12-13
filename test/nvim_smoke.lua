local parser_path = vim.fn.getcwd() .. "/build/stryke.so"

vim.treesitter.language.add("stryke", { path = parser_path })
vim.api.nvim_buf_set_lines(0, 0, -1, false, {
  "enum Direction { North, South }",
  "",
  "fn Direction::label($direction): Str {",
  "  match ($direction) {",
  '    Direction::North => "north",',
  '    Direction::South => "south",',
  '    _ => "unknown",',
  "  }",
  "}",
  "",
  "val @values = 1:10",
  "val @selected = (@values |> pipeline)",
  "  ->filter(fn { _ > 2 })",
  "  ->take(4)",
  "  ->collect",
})

local parser = vim.treesitter.get_parser(0, "stryke")
local trees = parser:parse()
local root = trees[1]:root()
assert(not root:has_error(), root:sexpr())
assert(vim.fn.exists(":InspectTree") == 2, "Neovim :InspectTree is unavailable")

vim.cmd("InspectTree")
vim.cmd("qa!")
