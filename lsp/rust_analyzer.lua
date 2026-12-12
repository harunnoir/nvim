-- Rust. Formatting goes through this server (it runs rustfmt), not conform.
return {
    cmd = { 'rust-analyzer' },
    filetypes = { 'rust' },
    root_markers = { 'Cargo.toml', 'rust-project.json', '.git' },
    settings = {
        ['rust-analyzer'] = {
            -- Clippy's lints show up as diagnostics, not just compiler errors.
            check = { command = 'clippy' },
        },
    },
}
