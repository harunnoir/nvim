-- Solidity (smart contracts). The server from Nomic Foundation understands Foundry and
-- Hardhat projects. Installed by sh/lang/solidity.sh.
return {
    cmd = { 'nomicfoundation-solidity-language-server', '--stdio' },
    filetypes = { 'solidity' },
    root_markers = { 'foundry.toml', 'hardhat.config.js', 'hardhat.config.ts', 'remappings.txt', '.git' },
}
