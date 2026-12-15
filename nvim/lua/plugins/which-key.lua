-- Useful plugin to show you pending keybinds.

return {
    'folke/which-key.nvim',
    event = 'VimEnter',
    ---@module 'which-key'
    ---@type wk.Opts
    ---@diagnostic disable-next-line: missing-fields
    opts = {
        -- delay between pressing a key and opening which-key (milliseconds)
        delay = 0,
        icons = { mappings = vim.g.have_nerd_font },
        preset = 'helix',
        -- defaults = {},

        -- Document existing key chains
        spec = {
            { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
            { '<leader>u', group = '[U]I' },
            { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } }, -- Enable gitsigns recommended keymaps first
            { 'gr', group = 'LSP Actions', mode = { 'n' } },
            {
                mode = { 'n', 'x' },
                { 's', group = 'surround' },
                { 'sa', desc = 'Add Surrounding' },
                { 'sd', desc = 'Delete Surrounding' },
                { 'sf', desc = 'Find Right Surrounding' },
                { 'sF', desc = 'Find Left Surrounding' },
                { 'sh', desc = 'Highlight Surrounding' },
                { 'sr', desc = 'Replace Surrounding' },
                { 'sn', desc = 'Update `n_lines`' },
            },
            { '<leader>t', group = 'Testing' },
        },
    },
    keys = {
        {
            '<leader>?',
            function() require('which-key').show { global = false } end,
            desc = 'Buffer Keymaps (which-key)',
        },
        {
            '<c-w><space>',
            function() require('which-key').show { keys = '<c-w>', loop = true } end,
            desc = 'Window Hydra Mode (which-key)',
        },
    },
}
