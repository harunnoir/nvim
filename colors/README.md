# colors/ — your own colorscheme

Every `colors/<name>.lua` becomes `:colorscheme <name>` and shows up in the picker.

Example in this folder: `paper.lua`, a small light theme with warm colors.

Try it: `:colorscheme paper`. Your normal scheme (`gruvbox-material`) comes back with
`:colorscheme gruvbox-material`; `everforest` and `limei` are kept as alternatives.

To make your own, copy `paper.lua`, change the name and the palette table `c`, and
adjust the groups. `:Inspect` on any text shows which group to change.
