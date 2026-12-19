local lsp = require('lsp-zero').preset({})

lsp.on_attach(function(_, bufnr)
    lsp.default_keymaps({ buffer = bufnr })
end)

require('lspconfig').rust_analyzer.setup({
    cmd = { vim.fn.expand('~/.rustup/toolchains/stable-x86_64-apple-darwin/bin/rust-analyzer') },
})

lsp.setup()
