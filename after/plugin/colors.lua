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
-- vim.api.nvim_set_hl(0, "@lsp.mod.unsafe.rust", { fg = "#ff0000" })


-- CSV Colors
vim.api.nvim_set_hl(0, "csvCol0", { fg = "#96e072" })
vim.api.nvim_set_hl(0, "csvCol1", { fg = "#59b7ff" })
vim.api.nvim_set_hl(0, "csvCol2", { fg = "#ae7dff" })
vim.api.nvim_set_hl(0, "csvCol3", { fg = "#ff9cea" })
vim.api.nvim_set_hl(0, "csvCol4", { fg = "#EE5D43" })
vim.api.nvim_set_hl(0, "csvCol5", { fg = "#FF9B3A" })
vim.api.nvim_set_hl(0, "csvCol6", { fg = "#EFC000" })

local colors = { "#96e072", "#59b7ff", "#ae7dff", "#ff9cea", "#EE5D43", "#FF9B3A", "#EFC000" }
for i = 0, 100 do
    vim.api.nvim_set_hl(0, "csvCol" .. i, { fg = colors[(i % #colors) + 1] })
end

-- vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = '#749AB7', bg = 'none', bold = false })

