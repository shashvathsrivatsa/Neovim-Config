function ColorMyPencils(color)
    color = color or 'tokyonight'
    vim.cmd('colorscheme ' .. color)

    -- Remove background color for Normal and NormalFloat
    vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
    vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })

    -- Remove background color for line numbers
    vim.api.nvim_set_hl(0, 'LineNr', { bg = 'none' })
    vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = '#B9E981', bg = 'none', bold = false })

    -- Optional: Remove background color for end-of-buffer '~' characters
    vim.api.nvim_set_hl(0, 'EndOfBuffer', { bg = 'none' })

    -- Remove unused code being grayed out
    vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", { fg = "none" })
end

vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", { fg = "none" })
vim.api.nvim_set_hl(0, "@lsp.mod.unsafe.rust", { fg = "#ff0000" })

-- vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = '#749AB7', bg = 'none', bold = false })

