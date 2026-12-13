-- Genuine additions on top of LazyVim's defaults.
-- Fuzzy finding is handled by LazyVim's default snacks.picker (no telescope).
return {
  -- Fugitive for :Git / :Gvdiffsplit (keymaps live in config/keymaps.lua).
  { "tpope/vim-fugitive" },
  -- Diffview for :DiffviewOpen / :DiffviewFileHistory (keymaps in config/keymaps.lua).
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      enhanced_diff_hl = true,
    },
  },
}
