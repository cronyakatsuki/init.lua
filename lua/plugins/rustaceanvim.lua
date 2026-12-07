-- rustaceanvim — rust-analyzer UX layer (:RustLsp ...)
-- NOTE: rust-analyzer is launched/configured by this plugin. Do NOT add
-- "rust_analyzer" to vim.lsp.enable() — that would spawn a second client.
vim.pack.add({
  { src = "https://github.com/mrcjkb/rustaceanvim", version = vim.version.range("^9") },
})

---@type RustaceanConfig
vim.g.rustaceanvim = {
  -- Lazy: only initialized when a rust buffer is opened
  server = {
    settings = {
      -- migrated from lua/lsp/rust-analyzer.lua
      ["rust-analyzer"] = {
        check = { command = "clippy" },
        cargo = {
          features = "all",
          buildScripts = { enable = true },
        },
        procMacro = { enable = true },
        inlayHints = {
          bindingModeHints = { enable = true },
          closingBraceHints = { enable = true },
          parameterHints = { enable = true },
        },
        files = { excludeDirs = { "target", ".direnv" } },
      },
    },
  },
}
