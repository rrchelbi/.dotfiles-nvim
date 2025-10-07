require("nvchad.configs.lspconfig").defaults()

local servers = {
  "rust_analyzer",
  "zls",
  "pyright",
  "html",
  "cssls",
  "ts_ls",
  "tailwindcss",
  "eslint",
  "clangd",
  "gopls",
  "svelte",
}

local capabilities = require("blink.cmp").get_lsp_capabilities()

vim.lsp.config("*", {
  capabilities = capabilities,
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
