local has_keymap_set = vim.keymap and vim.keymap.set

local function map(mode, lhs, rhs, opts)
  opts = opts or {}
  if has_keymap_set then
    vim.keymap.set(mode, lhs, rhs, opts)
    return
  end

  local legacy_opts = {
    noremap = true,
    silent = true,
  }

  if type(rhs) == "string" then
    vim.api.nvim_set_keymap(mode, lhs, rhs, legacy_opts)
  end
end

map("n", "<leader>w", "<cmd>w<cr>", { desc = "Write file" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit window" })
map("n", "<leader>Q", "<cmd>qa!<cr>", { desc = "Quit all (force)" })

map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Explorer" })
-- Find keymaps use LazyVim's default snacks.picker (keeps grep on fg, help on fh).
map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Find files" })
map("n", "<leader>fg", function() Snacks.picker.grep() end, { desc = "Live grep" })
map("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Buffers" })
map("n", "<leader>fh", function() Snacks.picker.help() end, { desc = "Help tags" })

map("n", "<leader>gs", "<cmd>Git<cr>", { desc = "Git status (fugitive)" })
map("n", "<leader>gd", "<cmd>Gvdiffsplit<cr>", { desc = "Git diff split" })
-- Diffview of local vs its remote tracking branch (e.g. fork/sure-james...HEAD
-- for sure-james here, i.e. only unpushed changes), so it shows what still
-- needs pushing by default. Falls back to the repo's default branch
-- (origin/HEAD, e.g. origin/main...HEAD), then to plain :DiffviewOpen
-- (working tree vs index) when not in a git repo.
local function diffview_open_default()
  local function git(args)
    local out = vim.fn.systemlist(vim.list_extend({ "git" }, args))
    return vim.v.shell_error == 0 and out[1] or nil
  end
  -- Remote tracking branch of the current branch (git config branch.<name>.merge)
  local base = git({ "rev-parse", "--abbrev-ref", "--symbolic-full-name", "@{u}" })
  if not base or base == "@{u}" then
    local head = git({ "symbolic-ref", "--short", "refs/remotes/origin/HEAD" })
    if head then
      base = head
    else
      for _, candidate in ipairs({ "main", "master" }) do
        if git({ "show-ref", "--verify", "--quiet", "refs/heads/" .. candidate }) ~= nil then
          base = candidate
          break
        end
      end
    end
  end
  if base then
    vim.cmd("DiffviewOpen " .. base .. "...HEAD")
  else
    vim.cmd("DiffviewOpen")
  end
end
map("n", "<leader>go", diffview_open_default, { desc = "Diffview open (vs remote branch)" })
map("n", "<leader>gc", "<cmd>DiffviewClose<cr>", { desc = "Diffview close" })
map("n", "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", { desc = "Diffview file history (current file)" })

map("n", "[d", "<cmd>lua vim.diagnostic.goto_prev()<cr>", { desc = "Prev diagnostic" })
map("n", "]d", "<cmd>lua vim.diagnostic.goto_next()<cr>", { desc = "Next diagnostic" })
map("n", "<leader>dd", "<cmd>lua vim.diagnostic.open_float()<cr>", { desc = "Line diagnostics" })

-- Move by wrapped screen lines when no count is given.
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Down (screen line)" })
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Up (screen line)" })
