-- nvim-dap: Debug Adapter Protocol client
-- nvim-dap-virtual-text: inline variable/eval values while stopped
-- nvim-dap-go: Go-specific DAP configuration (uses delve)

vim.pack.add({
  { src = "https://github.com/mfussenegger/nvim-dap" },
  { src = "https://github.com/theHamsta/nvim-dap-virtual-text" },
  { src = "https://github.com/leoluz/nvim-dap-go" },
  { src = "https://github.com/rcarriga/nvim-dap-ui" },
  { src = "https://github.com/nvim-neotest/nvim-nio" },
})

local dap = require("dap")
local dapui = require("dapui")

dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end

-- Go DAP configuration (requires delve on $PATH)
require("dap-go").setup({
  -- delve on PATH from nix shell
  dap_executable = "dlv",
})

dap.adapters.lldb = {
  type = "executable",
  command = "lldb-dap",
  name = "lldb"
}

dap.configurations.rust = {
  {
    name = "Debug executable",
    type = "lldb",
    request = "launch",
    program = function() return vim.fn.input("Path: ", "target/debug/", "file") end,
    cwd = "${workspaceFolder}",
  }
}

-- Keymaps for debugging
vim.keymap.set("n", "<Leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
vim.keymap.set("n", "<Leader>dc", dap.continue, { desc = "Continue / start debugger" })
vim.keymap.set("n", "<Leader>do", dap.step_over, { desc = "Step over" })
vim.keymap.set("n", "<Leader>di", dap.step_into, { desc = "Step into" })
vim.keymap.set("n", "<Leader>dO", dap.step_out, { desc = "Step out" })
vim.keymap.set("n", "<Leader>dr", dap.repl.toggle, { desc = "Toggle REPL" })
vim.keymap.set("n", "<Leader>dl", dap.run_last, { desc = "Run last debug session" })
