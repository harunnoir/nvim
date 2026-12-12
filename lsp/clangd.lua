-- C and C++. Without a compile_commands.json, clangd guesses flags; for 42 C++
-- (-std=c++98) put a .clangd file in the project: CompileFlags: { Add: [-std=c++98] }.
return {
    cmd = {
        'clangd',
        '--background-index',
        '--clang-tidy',
        '--completion-style=detailed',
        '--header-insertion=iwyu',
    },
    filetypes = { 'c', 'cpp' },
    root_markers = { '.clangd', 'compile_commands.json', 'compile_flags.txt', 'Makefile', '.git' },
}
