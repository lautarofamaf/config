return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      pyright = {}, -- Python
      clangd = { -- C y C++
        cmd = { "clangd", "--background-index" },
        filetypes = { "c", "cpp", "objc", "objcpp" },
      },
    },
  },
}
