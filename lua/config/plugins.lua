-- The plugin loader. Every file in lua/plugins/ is one feature and returns a
-- table of entries, plus an optional `config` function for the whole file.
--
-- An entry can be:
--   'owner/repo'                                    GitHub shorthand
--   { src = 'owner/repo', version = 'main' }        branch, tag or commit
--   { src = 'owner/repo', version = vim.version.range('1.*') }   semver range
--   { src = 'owner/repo', config = function() end } its own setup function
--   { 'owner/a', 'owner/b' }                        a group of entries
--
-- Without `version`, the repository's default branch is used.
-- An entry with `src` may also have `name`, `version` and `config`; anything
-- else is reported instead of being silently ignored.
-- Files load in alphabetical order. Neovim's own `vim.pack` fetches the plugins
-- and pins them in nvim-pack-lock.json (commit it).

local dir = vim.fn.stdpath('config') .. '/lua/plugins/'

-- Convert GitHub owner/repo shorthand to a full URL; leave real URLs alone.
local function url(src)
    if src:find('://', 1, true) or src:find('^git@') then
        return src
    end
    return 'https://github.com/' .. src
end

local specs, configs = {}, {}
local seen = {} -- url -> spec, so a plugin listed by two files is added once
local spec_fields = { src = true, name = true, version = true, config = true }

-- sh/install.sh reads this flag to know whether the headless install worked.
local function report(message)
    vim.g.config_plugin_errors = true
    vim.notify(message, vim.log.levels.ERROR)
end

local function add(entry, name)
    if type(entry) == 'string' then
        entry = { src = entry }
    end
    if type(entry) ~= 'table' then
        report('plugins/' .. name .. '.lua: an entry must be a string or a table')
    elseif type(entry.src) == 'string' then
        for key in pairs(entry) do
            if type(key) ~= 'string' or not spec_fields[key] then
                report('plugins/' .. name .. '.lua: unknown field "' .. tostring(key) .. '"')
            end
        end
        -- `version` is passed through untouched: vim.pack tells a range object
        -- apart from a string, so it must never be converted with tostring().
        local src = url(entry.src)
        local previous = seen[src]
        if not previous then
            local spec = { src = src, name = entry.name, version = entry.version }
            seen[src] = spec
            specs[#specs + 1] = spec
        elseif previous.version == nil then
            previous.version = entry.version
        elseif entry.version ~= nil and not vim.deep_equal(previous.version, entry.version) then
            -- A shared dependency (plenary, nui) is normal; two different pins are not.
            vim.notify(
                'plugins/' .. name .. '.lua: ' .. src .. ' is already pinned by another file; keeping that pin',
                vim.log.levels.WARN
            )
        end
        if entry.config then
            configs[#configs + 1] = { name = name, run = entry.config }
        end
    elseif #entry > 0 then
        -- A group is only a list of entries. Per-entry fields belong on
        -- `{ src = ..., config = ... }`; the file-level `config` is separate.
        for key in pairs(entry) do
            if type(key) ~= 'number' then
                report(
                    'plugins/' .. name .. '.lua: "' .. tostring(key) .. '" belongs on the file, not on a group entry'
                )
            end
        end
        for _, inner in ipairs(entry) do
            add(inner, name)
        end
    else
        report('plugins/' .. name .. '.lua: an entry is missing its src')
    end
end

for _, path in ipairs(vim.fn.glob(dir .. '*.lua', false, true)) do
    local name = vim.fn.fnamemodify(path, ':t:r')
    local ok, file = pcall(require, 'plugins.' .. name)
    if not ok then
        report('plugins/' .. name .. '.lua: ' .. file)
    elseif type(file) ~= 'table' then
        report('plugins/' .. name .. '.lua: must return a table')
    else
        for _, entry in ipairs(file) do
            add(entry, name)
        end
        if file.config then
            configs[#configs + 1] = { name = name, run = file.config }
        end
    end
end

-- sh/install.sh sets NVIM_INSTALL so the first fetch does not wait for a keypress.
local added, add_error = pcall(vim.pack.add, specs, { confirm = vim.env.NVIM_INSTALL == nil })
if not added then
    report('vim.pack: ' .. tostring(add_error))
end

for _, cfg in ipairs(configs) do
    local ok, err = pcall(cfg.run)
    if not ok then
        report('plugins/' .. cfg.name .. '.lua: ' .. tostring(err))
    end
end
