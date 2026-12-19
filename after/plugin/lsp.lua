local lsp = require("lsp-zero")

lsp.preset("recommended")

lsp.ensure_installed({
})

-- Fix Undefined global 'vim'
lsp.nvim_workspace()

local cmp = require('cmp')
local cmp_select = {behavior = cmp.SelectBehavior.Select}
local cmp_mappings = lsp.defaults.cmp_mappings({
    ['<C-b>'] = cmp.mapping.select_prev_item(cmp_select),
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
    cmd = { vim.fn.expand("~/.rustup/toolchains/stable-x86_64-apple-darwin/bin/rust-analyzer") },
    handlers = {
        ["textDocument/publishDiagnostics"] = function(err, result, ctx, config)
            if result and result.diagnostics then
                result.diagnostics = vim.tbl_filter(function(d)
                    return not (d.message and d.message:find("proc%-macro"))
                end, result.diagnostics)
            end
            vim.lsp.handlers["textDocument/publishDiagnostics"](err, result, ctx, config)
        end,
    },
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
                enable = false,
            },
            diagnostics = {
                disabled = { "unresolved-proc-macro" },
            },
        }
    }
})

vim.diagnostic.config({
    virtual_text = true,
    -- underline = false,
})

-- Suppress proc-macro diagnostics (Catalina can't run newer proc-macro server)
local function wrap_handler(name)
    local h = vim.diagnostic.handlers[name]
    local orig_show = h.show
    h.show = function(ns, bufnr, diagnostics, opts)
        diagnostics = vim.tbl_filter(function(d)
            return not (d.message and d.message:find("proc%-macro"))
        end, diagnostics)
        orig_show(ns, bufnr, diagnostics, opts)
    end
end
wrap_handler("virtual_text")
wrap_handler("underline")
wrap_handler("signs")

