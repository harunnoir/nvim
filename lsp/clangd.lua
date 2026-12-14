-- C and C++. Without a compile_commands.json, clangd guesses flags; for 42 C++
-- (-std=c++98) put a .clangd file in the project: CompileFlags: { Add: [-std=c++98] }.
-- For C++23 with the GCC from sh/lang/c.sh, see "C++23" in the README.
local cmd = {
    'clangd',
    '--background-index',
    '--clang-tidy',
    '--completion-style=detailed',
    '--header-insertion=iwyu',
}

-- If that GCC is installed, let clangd ask it where its headers are.
local gxx = vim.fn.exepath('g++-latest')
if gxx ~= '' then
    table.insert(cmd, '--query-driver=' .. gxx)
end

return {
    cmd = cmd,
    filetypes = { 'c', 'cpp' },
    root_markers = { '.clangd', 'compile_commands.json', 'compile_flags.txt', 'Makefile', '.git' },
}
