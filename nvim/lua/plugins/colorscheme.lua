-- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
return {
    -- {
    --     'folke/tokyonight.nvim',
    --     enabled = false,
    --     priority = 1000, -- Make sure to load this before all the other start plugins.
    --     config = function()
    --         ---@diagnostic disable-next-line: missing-fields
    --         require('tokyonight').setup {
    --             styles = {
    --                 comments = { italic = false }, -- Disable italics in comments
    --             },
    --         }
    --
    --         -- Load the colorscheme here.
    --         -- Like many other themes, this one has different styles, and you could load
    --         -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
    --         vim.cmd.colorscheme 'tokyonight-night'
    --     end,
    -- },
    {
        'sainnhe/gruvbox-material',
        lazy = false,
        priority = 1000,
        config = function()
            -- Optionally configure and load the colorscheme
            -- directly inside the plugin declaration.
            vim.g.gruvbox_material_enable_italic = true
            -- vim.g.gruvbox_material_transparent_background = 1
            vim.g.gruvbox_material_background = 'hard' -- "hard", "medium", or "soft"
            vim.g.gruvbox_material_foreground = 'material' -- "material", "mix", or "original"
            vim.cmd.colorscheme 'gruvbox-material'
        end,
    },
}
