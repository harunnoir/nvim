--[[ return {
    -- "nvim-lua/plenary.nvim",
    {
        src = "ThePrimeagen/harpoon",
        version = 'harpoon2',
        config = function()
            require("harpoon"):setup({
                settings = {
                    save_on_toggle = true,
                    sync_on_ui_close = true,
                },
            })
        end,
    },
} ]]
return {}
