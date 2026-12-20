# spell/ — your spelling dictionary

`en.utf-8.add` is the plain word list. Neovim reads `en.utf-8.spl`, the compiled
version of that list.

After editing `en.utf-8.add`, rebuild it from the config folder:

    nvim --headless "+mkspell! spell/en spell/en.utf-8.add" +qa

Commit both files so a fresh clone gets the same dictionary.
