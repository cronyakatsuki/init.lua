return {
  settings = {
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
      files = { excludeDirs = { "target", ".direnv" } }
    }
  }
}
