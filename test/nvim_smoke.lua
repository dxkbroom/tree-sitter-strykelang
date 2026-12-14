local parser_path = vim.fn.getcwd() .. "/build/stryke.so"

vim.opt.rtp:append(vim.fn.getcwd())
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
  "",
  "fn Project::PipelineAdvanced::count_if($pred, @items) {",
  "  var $count = 0",
  "  ~> @items ep {",
  "    $count++ if $pred(_)",
  "  }",
  "  $count",
  "}",
})

local parser = vim.treesitter.get_parser(0, "stryke")
local trees = parser:parse()
local root = trees[1]:root()
assert(not root:has_error(), root:sexpr())

local highlights = assert(vim.treesitter.query.get("stryke", "highlights"))
local captures = {}
for id in highlights:iter_captures(root, 0, 0, -1) do
  captures[highlights.captures[id]] = true
end
-- Sigil-only highlights: `$` / `@` / `%` are @variable.scalar|array|hash,
-- not @variable.parameter (that capture was retired to stop @$pq flicker).
for _, capture in ipairs({
  "keyword.function",
  "function",
  "keyword.type",
  "type",
  "variable.scalar",
  "variable.array",
  "operator",
  "function.builtin",
}) do
  assert(captures[capture], "Missing Stryke highlight capture @" .. capture)
end

assert(vim.fn.exists(":InspectTree") == 2, "Neovim :InspectTree is unavailable")

vim.cmd("InspectTree")
vim.cmd("qa!")
