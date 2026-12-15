-- Competitest
vim.keymap.set('n', '<leader>tr', '<cmd>CompetiTest run<CR>', { desc = 'Run tests' })
vim.keymap.set('n', '<leader>ta', '<cmd>CompetiTest add_testcase<CR>', { desc = 'Add testcase' })
vim.keymap.set('n', '<leader>te', '<cmd>CompetiTest edit_testcase<CR>', { desc = 'Edit testcase' })
vim.keymap.set('n', '<leader>td', '<cmd>CompetiTest delete_testcase<CR>', { desc = 'Delete testcase' })
vim.keymap.set('n', '<leader>tu', '<cmd>CompetiTest show_ui<CR>', { desc = 'CompetiTest UI' })

vim.keymap.set('x', '<leader>p', '"_dP', { desc = 'Paste without overwriting clipboard' })

local function open_asm_preview()
    local file = vim.fn.expand '%:p'
    if file == '' or vim.bo.filetype ~= 'c' then return end

    local asm_file = vim.fn.expand '%:p:r' .. '.s'

    -- Compile to verbose Intel assembly asynchronously
    vim.system({ 'gcc', '-S', '-O2', '-masm=intel', '-fverbose-asm', file, '-o', asm_file }, {}, function(out)
        vim.schedule(function()
            if out.code ~= 0 then
                vim.notify('Assembly generation failed:\n' .. out.stderr, vim.log.levels.ERROR)
                return
            end

            -- Open or focus the assembly split
            local asm_buf = vim.fn.bufadd(asm_file)
            vim.fn.bufload(asm_buf)

            local win = vim.fn.bufwinid(asm_buf)
            if win == -1 then
                vim.cmd('vsplit ' .. vim.fn.fnameescape(asm_file))
            else
                vim.api.nvim_set_current_win(win)
            end

            vim.bo[asm_buf].filetype = 's'
        end)
    end)
end

vim.keymap.set('n', 'ts', open_asm_preview, { desc = 'Preview C Assembly' })

vim.keymap.set('n', '<leader>qq', '<cmd>wqa<cr>', { desc = 'Quit All' })
