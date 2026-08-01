-- Genuine additions on top of LazyVim's defaults.
return {
  -- Fugitive for :Git / :Gvdiffsplit (keymaps live in config/keymaps.lua).
  { "tpope/vim-fugitive" },

  -- Telescope, kept because the <leader>ff / fg / fb / fh keymaps target it.
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      defaults = {
        preview = { treesitter = false },
      },
    },
  },
}
