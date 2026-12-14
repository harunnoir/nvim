;; extends

; Example query extension: also fold `if` and `for` blocks in Lua files.
; Open a Lua file and press `za` on an `if` to try it. `:InspectTree` shows the node names.
(if_statement) @fold
(for_statement) @fold
