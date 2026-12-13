-- Smoke-test: markdown ```stryke fences inject the Stryke parser without error
-- for the pipeline snippets used in LSP hover docs.
local parser_path = vim.fn.getcwd() .. "/build/stryke.so"

vim.opt.rtp:append(vim.fn.getcwd())
vim.treesitter.language.add("stryke", { path = parser_path })
vim.treesitter.language.register("stryke", { "stryke", "stk", "strykelang" })

assert(vim.treesitter.language.get_lang("stk") == "stryke")

local md = table.concat({
  "**`ep`** — shorthand for `e { p }` (foreach + print).",
  "",
  "```stryke",
  "qw(a b c) |> ep            # prints a, b, c (one per line)",
  "```",
  "",
  "```stryke",
  "filef |> sorted |> ep      # print sorted file list",
  "```",
}, "\n")

local buf = vim.api.nvim_create_buf(false, true)
vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(md, "\n", { plain = true }))

local parser = assert(vim.treesitter.get_parser(buf, "markdown"))
parser:parse(true)

local stryke_trees = 0
local stryke_errors = 0
parser:for_each_tree(function (tree, ltree)
  if ltree:lang() == "stryke" then
    stryke_trees = stryke_trees + 1
    if tree:root():has_error() then
      stryke_errors = stryke_errors + 1
    end
  end
end)

assert(stryke_trees == 2, "expected 2 stryke injections, got " .. stryke_trees)
assert(stryke_errors == 0, "hover pipeline examples should parse without ERROR nodes")

vim.cmd("qa!")
