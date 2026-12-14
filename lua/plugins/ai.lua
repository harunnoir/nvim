-- 99: an AI agent inside the editor (ThePrimeagen/99). It runs the `opencode` command-line
-- tool, which sh/lang/ai.sh installs into your tools folder. Set it up once:
--     :AiLogin   connect a provider (GitHub Copilot, ...)
--     :AiModel   pick a model; the choice is remembered
-- Keys: <leader>9s search the project, <leader>9v replace the selection, <leader>9o reopen a
-- past result, <leader>9x stop, <leader>9l logs, <leader>9m model, <leader>9a login.
-- (User commands must start with a capital letter, so these are :Ai..., not :99....)
return {
    { src = 'ThePrimeagen/99' },
    -- 99 needs this for completion.source = 'blink'
    { src = 'saghen/blink.compat', version = vim.version.range('2.*') },

    config = function()
        local _99 = require('99')

        -- The chosen model lives in a small file, so it survives restarts and needs no editing
        -- here. NVIM_99_MODEL in the environment wins (for example github-copilot/gpt-5).
        local model_file = vim.fn.stdpath('state') .. '/99-model'

        local function saved_model()
            if vim.env.NVIM_99_MODEL and vim.env.NVIM_99_MODEL ~= '' then
                return vim.env.NVIM_99_MODEL
            end
            local file = io.open(model_file)
            if not file then
                return nil
            end
            local model = vim.trim(file:read('*l') or '')
            file:close()
            return model ~= '' and model or nil
        end

        local chosen = saved_model()
        local basename = vim.fs.basename(vim.uv.cwd())

        _99.setup({
            model = chosen, -- nil keeps the provider's default
            logger = {
                level = _99.DEBUG,
                path = '/tmp/' .. basename .. '.99.debug',
                print_on_error = true,
            },
            tmp_dir = './tmp', -- must stay inside the project, or opencode hits permission errors
            completion = { source = 'blink' },
            md_files = { 'AGENT.md' },
        })

        -- Checked when you press a key, not at startup, so installing opencode while Neovim is
        -- open works without a restart.
        local function have_cli()
            if vim.fn.executable('opencode') == 1 then
                return true
            end
            vim.notify('99 needs the opencode tool: run sh/lang/ai.sh, then :AiLogin', vim.log.levels.WARN)
            return false
        end

        -- GitHub Copilot and opencode's own models first, the rest alphabetical.
        local function rank(model)
            if model:find('^github%-copilot/') then
                return 0
            elseif model:find('^opencode/') then
                return 1
            end
            return 2
        end

        -- List the models opencode knows and let you pick one. `after` runs once a model is set.
        local function pick_model(after)
            if not have_cli() then
                return
            end
            vim.system(
                { 'opencode', 'models' },
                { text = true },
                vim.schedule_wrap(function(result)
                    local models = {}
                    for line in (result.stdout or ''):gmatch('[^\r\n]+') do
                        line = vim.trim(line)
                        if line:find('/', 1, true) then
                            models[#models + 1] = line
                        end
                    end
                    if result.code ~= 0 or #models == 0 then
                        return vim.notify(
                            'Could not list models. Run :AiLogin first.\n' .. vim.trim(result.stderr or ''),
                            vim.log.levels.ERROR
                        )
                    end
                    table.sort(models, function(a, b)
                        if rank(a) ~= rank(b) then
                            return rank(a) < rank(b)
                        end
                        return a < b
                    end)
                    vim.ui.select(models, { prompt = '99 model' }, function(choice)
                        if not choice then
                            return
                        end
                        _99.set_model(choice)
                        chosen = choice
                        pcall(vim.fn.writefile, { choice }, model_file)
                        vim.notify('99 model: ' .. choice)
                        if after then
                            after()
                        end
                    end)
                end)
            )
        end

        -- Run an action; if no model was ever chosen, ask for one first.
        local function ready(action)
            return function()
                if not have_cli() then
                    return
                end
                if chosen then
                    action()
                else
                    pick_model(action)
                end
            end
        end

        local function login()
            if not have_cli() then
                return
            end
            vim.cmd('botright 14new')
            vim.fn.jobstart({ 'opencode', 'auth', 'login' }, { term = true })
            vim.cmd.startinsert()
        end

        vim.api.nvim_create_user_command('AiModel', function()
            pick_model()
        end, { desc = 'Choose the model 99 uses' })
        vim.api.nvim_create_user_command('AiLogin', login, { desc = 'Connect opencode to a provider' })

        local map = vim.keymap.set
        map(
            'n',
            '<leader>9s',
            ready(function()
                _99.search()
            end),
            { desc = '99: search the project' }
        )
        map(
            'x',
            '<leader>9v',
            ready(function()
                _99.visual()
            end),
            { desc = '99: replace the selection' }
        )
        map('n', '<leader>9o', function()
            _99.open()
        end, { desc = '99: reopen a past result' })
        map('n', '<leader>9m', function()
            pick_model()
        end, { desc = '99: choose the model' })
        map('n', '<leader>9a', login, { desc = '99: log in to a provider' })
        map('n', '<leader>9x', function()
            _99.stop_all_requests()
        end, { desc = '99: stop requests' })
        map('n', '<leader>9l', function()
            _99.view_logs()
        end, { desc = '99: view logs' })
    end,
}
