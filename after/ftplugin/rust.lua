-- Buffer-local Rust keymaps (rustaceanvim). Loaded per rust buffer.
local bufnr = vim.api.nvim_get_current_buf()

-- <leader>r group label, buffer-local so it doesn't show in other buffers
local ok_wk, wk = pcall(require, "which-key")
if ok_wk then
  wk.add({
    { "<leader>r", group = "Rust", buffer = bufnr },
  })
end

local function rustlsp(...)
  vim.cmd.RustLsp({ ... })
end

vim.keymap.set("n", "<leader>rr", function() rustlsp("runnables") end,
  { silent = true, buffer = bufnr, desc = "Runnables" })
vim.keymap.set("n", "<leader>rt", function() rustlsp("testables") end,
  { silent = true, buffer = bufnr, desc = "Testables" })
vim.keymap.set("n", "<leader>rd", function() rustlsp("debuggables") end,
  { silent = true, buffer = bufnr, desc = "Debuggables" })
vim.keymap.set("n", "<leader>rh", function() rustlsp("hover", "actions") end,
  { silent = true, buffer = bufnr, desc = "Hover actions" })
vim.keymap.set("n", "<leader>rm", function() rustlsp("expandMacro") end,
  { silent = true, buffer = bufnr, desc = "Expand macro" })
vim.keymap.set("n", "<leader>re", function() rustlsp("explainError") end,
  { silent = true, buffer = bufnr, desc = "Explain error" })
vim.keymap.set("n", "<leader>rf", function() rustlsp("flyCheck", "run") end,
  { silent = true, buffer = bufnr, desc = "Fly check" })
vim.keymap.set("n", "<leader>ra", function() rustlsp("codeAction") end,
  { silent = true, buffer = bufnr, desc = "Grouped code actions" })
