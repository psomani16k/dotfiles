return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "williamboman/mason.nvim",
  },
  config = function()
    require("mason").setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗"
        }
      }
    })

    require("mason-lspconfig").setup {
      ensure_installed = {
        "clangd",
        "fish_lsp",
        "gopls",
        "gradle_ls",
        "html",
        "jsonls",
        "jsonnet_ls",
        "lua_ls",
        "markdown_oxide",
        "marksman",
        "oxfmt",
        "protols",
        "rust_analyzer",
        "rust_analyzer",
        "starlark_rust",
        "taplo",
        "tinymist",
        "ts_ls",
      },
    }
  end
}
