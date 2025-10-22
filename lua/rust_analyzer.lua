vim.lsp.config('rust_analyzer', {
  settings = {
    ['rust-analyzer'] = {
      cargo = {
        allFeatures = true,
        loadOutDirsFromCheck = true,
      },
      checkOnSave = true,
      check = {
        allTargets = true,
      },
      procMacro = {
        enable = true,
      },
    },
  },
})
vim.lsp.enable 'rust_analyzer'

-- vim: ts=2 sts=2 sw=2 et
