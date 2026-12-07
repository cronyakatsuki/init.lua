vim.pack.add({
  { src = "https://github.com/neovim/nvim-lspconfig" },
})

-- lazydev.nvim — deferred until a Lua file is opened
vim.pack.add({
  { src = "https://github.com/folke/lazydev.nvim" },
}, {
  load = function() end,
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
