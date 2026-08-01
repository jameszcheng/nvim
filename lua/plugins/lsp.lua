-- LazyVim already wires up mason + nvim-lspconfig + on_attach keymaps
-- (gd, gr, K, <leader>ca, <leader>cr rename, etc.). Here we just declare the
-- language servers we want auto-installed and any per-server settings.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {},
        pyright = {},
        ts_ls = {},
        lua_ls = {
          settings = {
            Lua = {
              diagnostics = { globals = { "vim" } },
            },
          },
        },
      },
    },
  },
}
