-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

---@module 'lazy'
---@type LazySpec
return {
    'nvim-neo-tree/neo-tree.nvim',
    version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        'nvim-tree/nvim-web-devicons', -- not strictly required, but recommended
        'MunifTanjim/nui.nvim',
    },
    lazy = false,
    keys = {
        { '\\', ':Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true },
    },
    ---@module 'neo-tree'
    ---@type neotree.Config
    opts = {
        filesystem = {
            follow_current_file = {
                enabled = true,
                leave_dirs_open = true, -- Keeps previously expanded directories open
            },
            window = {
                mappings = {
                    ['\\'] = 'close_window',
                },
            },
        },
        buffers = {
            follow_current_file = {
                enabled = true,
                leave_dirs_open = true, -- Keeps directories open in the buffers view as well
            },
        },
        -- source_selector = {
        --     winbar = false, -- toggle to show selector on winbar
        --     statusline = true, -- toggle to show selector on statusline
        --     show_scrolled_off_parent_node = false, -- boolean
        --     sources = { -- table
        --         {
        --             source = 'filesystem', -- string
        --             display_name = ' 󰉓 Files ', -- string | nil
        --         },
        --         {
        --             source = 'buffers', -- string
        --             display_name = ' 󰈚 Buffers ', -- string | nil
        --         },
        --         {
        --             source = 'git_status', -- string
        --             display_name = ' 󰊢 Git ', -- string | nil
        --         },
        --     },
        --     content_layout = 'start', -- string
        --     tabs_layout = 'equal', -- string
        --     truncation_character = '…', -- string
        --     tabs_min_width = nil, -- int | nil
        --     tabs_max_width = nil, -- int | nil
        --     padding = 0, -- int | { left: int, right: int }
        --     separator = { left = '▏', right = '▕' }, -- string | { left: string, right: string, override: string | nil }
        --     separator_active = nil, -- string | { left: string, right: string, override: string | nil } | nil
        --     show_separator_on_edge = false, -- boolean
        --     highlight_tab = 'NeoTreeTabInactive', -- string
        --     highlight_tab_active = 'NeoTreeTabActive', -- string
        --     highlight_background = 'NeoTreeTabInactive', -- string
        --     highlight_separator = 'NeoTreeTabSeparatorInactive', -- string
        --     highlight_separator_active = 'NeoTreeTabSeparatorActive', -- string
        -- },
    },
}
