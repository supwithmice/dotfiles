return {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    event = 'VeryLazy',
    opts = {
        options = {
            globalstatus = true,
            icons_enabled = vim.g.have_nerd_font,
            -- component_separators = '|',
            -- section_separators = '',
            section_separators = { left = '', right = '' }, -- Rounded bubbles
            component_separators = { left = '', right = '' },
            -- • Rounded / Bubbles: left = "", right = "" (inner:  / )
            -- • Classic Powerline Triangles: left = "", right = "" (inner:  / )
        },
        tabline = {
            lualine_b = { 'tabs' },
            lualine_y = { 'buffers' },
        },
        sections = {
            lualine_a = { 'mode' },
            lualine_b = {
                'branch',
                'diff',
            },
            lualine_c = {
                {
                    'filename',
                    file_status = true, -- Displays file status (readonly status, modified status)
                    newfile_status = false, -- Display new file status (new file means no write after created)
                    path = 4, -- 0: Just the filename
                    -- 1: Relative path
                    -- 2: Absolute path
                    -- 3: Absolute path, with tilde as the home directory
                    -- 4: Filename and parent dir, with tilde as the home directory

                    shorting_target = 40, -- Shortens path to leave 40 spaces in the window
                    -- for other components. (terrible name, any suggestions?)
                    -- It can also be a function that returns
                    -- the value of `shorting_target` dynamically.
                    symbols = {
                        modified = '[+]', -- Text to show when the file is modified.
                        readonly = '[-]', -- Text to show when the file is non-modifiable or readonly.
                        unnamed = '[No Name]', -- Text to show for unnamed buffers.
                        newfile = '[New]', -- Text to show for newly created file before first write
                    },
                },
            },
            lualine_x = {
                {
                    'diagnostics',
                    sources = { 'nvim_diagnostic' },
                    sections = { 'error', 'warn', 'info', 'hint' },
                    diagnostics_color = {
                        -- Same values as the general color option can be used here.
                        error = 'DiagnosticError', -- Changes diagnostics' error color.
                        warn = 'DiagnosticWarn', -- Changes diagnostics' warn color.
                        info = 'DiagnosticInfo', -- Changes diagnostics' info color.
                        hint = 'DiagnosticHint', -- Changes diagnostics' hint color.
                    },

                    symbols = {
                        error = ' ',
                        warn = ' ',
                        info = ' ',
                        hint = '   ',
                    },
                    colored = true, -- Displays diagnostics status in color if set to true.
                    update_in_insert = false, -- Update diagnostics in insert mode.
                    always_visible = false, -- Show diagnostics even if there are none.
                },
                'lsp_status',
                'encoding',
                'fileformat',
                'filetype',
            },
            lualine_y = { 'progress', 'location' },
            lualine_z = {
                {
                    'datetime',
                    -- options: default, us, uk, iso, or your own format string ("%H:%M", etc..)
                    style = '%H:%M',
                },
            },
        },
    },
}
