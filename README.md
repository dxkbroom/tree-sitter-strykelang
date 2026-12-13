# tree-sitter-strykelang

A Tree-sitter grammar for StrykeLang source files (`.stk`).

The grammar starts from the Perl Tree-sitter grammar because Stryke is
Perl-compatible, while adding first-class syntax for Stryke extensions:
typed `fn` declarations and closures, `var`/`val` bindings, structs, enums,
traits and class fields, `match` expressions, numeric ranges, pipe-forward
expressions, thread macros, and callable scalar variables. Newline statement
boundaries are enabled for Stryke constructs.
Upstream Perl grammar code and its regression corpus are retained under their
MIT license; see [`LICENSES/tree-sitter-perl-MIT.txt`](LICENSES/tree-sitter-perl-MIT.txt).

## Development

Requirements are managed by mise. Install them once, then use the project tasks:

```sh
mise install
mise tasks ls
mise run test
mise run build
mise run nvim:test
```

`mise run check` runs the full local validation sequence.

`stryke --ast FILE` reports the compiler's semantic AST. This grammar produces
a Tree-sitter concrete syntax tree for editor features such as `:InspectTree`;
the two trees have different purposes and shapes.

## Neovim

The generated parser is named `stryke` and recognizes the `stk` extension.
Queries live under `queries/stryke/` so appending this repo to `runtimepath`
loads highlights, folds, injections, and textobjects automatically.

Once the grammar is installed, Neovim can use `:InspectTree` for `.stk` buffers.
Markdown fences tagged `stryke`, `stk`, or `strykelang` resolve to this parser.

Bare pipeline stages like `|> ep` (no block) are supported. Put each hover
example in its own fence: adjacent pipeline expressions are not newline-
terminated statements, so one shared fence glues them into a single ERROR tree.
Numeric ranges like `1:5 |> …` as free-standing expressions are not in `_term`
yet (ternary `? :` conflict).
