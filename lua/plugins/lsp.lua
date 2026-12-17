vim.pack.add({
  { src = "https://github.com/neovim/nvim-lspconfig" },
})

-- lazydev.nvim — deferred until a Lua file is opened
vim.pack.add({
  { src = "https://github.com/folke/lazydev.nvim" },
}, {
  load = function() end,
})

-- inline diagnostic on crack^2
vim.pack.add({
  { src = "https://github.com/rachartier/tiny-inline-diagnostic.nvim" },
})

require("tiny-inline-diagnostic").setup({
  options = {
    show_source = {
      enabled = true,
    },
    multilines = {
      enabled = true,
    },
  },
})

-- Enable some settings globally
vim.lsp.config("*", {
  -- allow for multiline token support
  capabilities = {
    textDocument = {
      semanticTokens = {
        multilineTokenSupport = true,
      }
    }
  },
  -- make .git always be a root marker
  root_markers = { '.git' },
})

-- Load per-server settings from lsp/*.lua
-- Maps: module name (filename) -> LSP server name
local server_configs = {
  go = "gopls",    -- lsp/go.lua  -> gopls settings
  nixd = "nixd",
  qmlls = "qmlls", -- lsp/qmlls.lua -> qmlls via qmlls6
  -- rust_analyzer is NOT here: rustaceanvim owns the rust-analyzer client
  -- (see lua/plugins/rustaceanvim.lua)
}
for mod, server in pairs(server_configs) do
  local ok, settings = pcall(require, "lsp." .. mod)
  if ok and settings then
    vim.lsp.config(server, settings)
  end
end

-- enable specific language servers
vim.lsp.enable({
  "nixd",
  "lua_ls",
  "jsonls",
  "html",
  "marksman",
  "gopls",
  "ruff",
  "basedpyright",
  "yamlls",
  "bashls",
  "just",
  "taplo",
  "qmlls",
  "ts_ls",
  -- rust_analyzer handled by rustaceanvim, not vim.lsp.enable
})

-- Only activate lazydev.nvim when editing Lua files
vim.api.nvim_create_autocmd("FileType", {
  pattern = "lua",
  callback = function()
    vim.cmd.packadd("lazydev.nvim")
    require("lazydev").setup()
  end,
})

-- Enable inlay hints for rust
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    if vim.bo[args.buf].filetype == "rust" then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end
  end,
})

-- ── LSP keymaps ─────────────────────────────────────────────────
-- Bare g-keys (additive to built-in gr* defaults)
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })

-- <leader>l* mirrors of the gr family (mnemonic suffixes)
vim.keymap.set("n", "<leader>lca", vim.lsp.buf.code_action, { desc = "Code action" })
vim.keymap.set("n", "<leader>lrr", vim.lsp.buf.rename, { desc = "Rename" })
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.references, { desc = "References" })
vim.keymap.set("n", "<leader>li", vim.lsp.buf.implementation, { desc = "Implementation" })
vim.keymap.set("n", "<leader>lt", vim.lsp.buf.type_definition, { desc = "Type definition" })
vim.keymap.set("n", "<leader>ld", vim.lsp.buf.declaration, { desc = "Declaration" })
vim.keymap.set("n", "<leader>lx", vim.lsp.codelens.run, { desc = "Run codelens" })

-- Inlay hints toggle (rust auto-enables on LspAttach, see above)
vim.keymap.set("n", "<leader>lh", function()
  local on = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
  vim.lsp.inlay_hint.enable(not on, { bufnr = 0 })
  vim.notify("Inlay hints " .. (on and "off" or "on"))
end, { desc = "Toggle inlay hints" })
