# queries/ — change how treesitter highlights, folds or selects a language

Empty on purpose: the parsers installed by `sh/lang/*.sh` bring good queries.
Add `queries/<language>/<kind>.scm` to extend or override one. Kinds:
`highlights`, `injections`, `folds`, `indents`, `locals`, and `textobjects`
(used by the `af`/`if`/`ac` keys). Neovim ignores this README.

Start the file with `;; extends` to add to the built-in queries; without it the
file replaces them.

Example, `queries/python/highlights.scm`: color a `self` parameter like a keyword
(illustrative; check the node names with `:InspectTree` on a Python file).

```scheme
;; extends

((identifier) @variable.builtin
  (#eq? @variable.builtin "self"))
```

Debug loop: open a file, `:InspectTree` to see nodes, `:EditQuery` to try a query
live, then save the working one here.
