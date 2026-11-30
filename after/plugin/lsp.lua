local lsp = require("lsp-zero")

lsp.preset("recommended")

lsp.ensure_installed({
})

-- Fix Undefined global 'vim'
lsp.nvim_workspace()

local cmp = require('cmp')
local cmp_select = {behavior = cmp.SelectBehavior.Select}
local cmp_mappings = lsp.defaults.cmp_mappings({
    ['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
    ['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
    -- ['<Tab>'] = cmp.mapping.confirm({ select = true }),
    ["<C-Space>"] = cmp.mapping.complete(),
})

cmp_mappings['<Tab>'] = nil
cmp_mappings['<S-Tab>'] = nil

lsp.setup_nvim_cmp({
    mapping = cmp_mappings
})

lsp.set_preferences({
    suggest_lsp_servers = true,
    sign_icons = {}
})

local function my_on_attach(client, bufnr)
    local opts = {buffer = bufnr, remap = false}

    vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
    -- vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
    vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end, opts)
    vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, opts)
    vim.keymap.set("n", "[d", function() vim.diagnostic.goto_next() end, opts)
    vim.keymap.set("n", "]d", function() vim.diagnostic.goto_prev() end, opts)
    vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end, opts)
    vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end, opts)
    vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end, opts)
    vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)
end

lsp.on_attach(my_on_attach)

lsp.setup()

require('lspconfig').clangd.setup({
    on_attach = my_on_attach,
    cmd = { "/opt/local/libexec/llvm-17/bin/clangd" },
})

require('lspconfig').rust_analyzer.setup({
    on_attach = my_on_attach,
    cmd = { vim.fn.expand("~/.local/share/nvim/mason/bin/rust-analyzer") },
    settings = {
        ["rust-analyzer"] = {
            cargo = {
                sysroot = vim.fn.expand("~/.rustup/toolchains/stable-x86_64-apple-darwin"),
                sysrootSrc = vim.fn.expand("~/.rustup/toolchains/stable-x86_64-apple-darwin/lib/rustlib/src/rust/library"),
                extraEnv = {
                    PATH = vim.fn.expand("~/.cargo/bin") .. ":/opt/local/bin:/usr/local/bin:/usr/bin:/bin",
                    RUSTC = vim.fn.expand("~/.cargo/bin/rustc"),
                    CARGO = vim.fn.expand("~/.cargo/bin/cargo"),
                },
            },
            procMacro = {
                enable = true,
                server = vim.fn.expand("~/.local/share/nvim/mason/bin/rust-analyzer"),
            },
        }
    }
})

vim.diagnostic.config({
    virtual_text = true,
    -- underline = false,
})

