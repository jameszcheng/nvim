-- Extend LazyVim's treesitter parser list (LazyVim merges these in).
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "c",
        "cpp",
        "json",
        "lua",
        "markdown",
        "python",
        "vim",
        "yaml",
      },
    },
  },
}
