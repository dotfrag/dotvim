require("gitsigns").setup({
  -- signs = {
  --   add = { text = "▎" },
  --   change = { text = "▎" },
  --   delete = { text = "" },
  --   topdelete = { text = "" },
  --   changedelete = { text = "▎" },
  --   untracked = { text = "▎" },
  -- },
  -- signs_staged = {
  --   add = { text = "▎" },
  --   change = { text = "▎" },
  --   delete = { text = "" },
  --   topdelete = { text = "" },
  --   changedelete = { text = "▎" },
  -- },
  on_attach = function(buffer)
    local gs = require("gitsigns")

    local function map(mode, l, r, desc)
      vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc })
    end

    -- Navigation
    map("n", "]c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
      else
        gs.nav_hunk("next")
      end
    end, "Next Hunk")

    map("n", "[c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
      else
        gs.nav_hunk("prev")
      end
    end, "Prev Hunk")

    -- stylua: ignore start

    -- Navigation
    -- FIXME: disabled to prevent multicursor Q mapping conflict
    -- map("n", "]C", function() gs.nav_hunk("last") end, "Last Hunk")
    -- map("n", "[C", function() gs.nav_hunk("first") end, "First Hunk")
    map("n", "]h", function() gs.nav_hunk("next") end, "Next Hunk")
    map("n", "[h", function() gs.nav_hunk("prev") end, "Prev Hunk")
    map("n", "]H", function() gs.nav_hunk("last") end, "Last Hunk")
    map("n", "[H", function() gs.nav_hunk("first") end, "First Hunk")

    -- Stage/Rest Hunks
    map("n", "<leader>hs", gs.stage_hunk, "Stage Hunk")
    map("n", "<leader>hr", gs.reset_hunk, "Reset Hunk")
    map("v", "<leader>hs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage Hunk")
    map("v", "<leader>hr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset Hunk")

    -- Stage/Reset Buffer
    map("n", "<leader>hS", gs.stage_buffer, "Stage Buffer")
    map("n", "<leader>hR", gs.reset_buffer, "Reset Buffer")

    -- Preview Hunks
    map("n", "<leader>hp", gs.preview_hunk, "Preview Hunk")
    map("n", "<leader>hi", gs.preview_hunk_inline, "Preview Hunk Inline")

    -- Blame
    map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame Line")
    map("n", "<leader>hB", function() gs.blame() end, "Blame File")

    -- Diff
    map("n", "<leader>hd", gs.diffthis, "Diff This")
    map("n", "<leader>hD", function() gs.diffthis("~") end, "Diff This ~")

    -- Quickfix
    map("n", "<leader>hq", gs.setqflist, "Quickfix Hunks Buffer")
    map("n", "<leader>hQ", function() gs.setqflist("all") end, "Quickfix Hunks All")

    -- Toggles
    map("n", "<leader>tb", gs.toggle_current_line_blame, "Current Line Blame")
    map("n", "<leader>htb", gs.toggle_current_line_blame, "Current Line Blame")
    map("n", "<leader>tw", gs.toggle_word_diff, "Word Diff")
    map("n", "<leader>htw", gs.toggle_word_diff, "Word Diff")
    map("n", "<leader>uG", function() require("gitsigns").toggle_signs() end, "Git Signs")

    -- Text Object
    map({ "o", "x" }, "ih", gs.select_hunk, "Select Hunk")
  end,
})

require("neogit").setup({
  -- kind = "floating",
  -- floating = {
  --   width = 0.9,
  --   height = 0.8,
  -- },
  signs = {
    hunk = { "", "" },
    item = { "", "" },
    section = { "", "" },
  },
})
vim.keymap.set("n", "<leader>gn", "<cmd>Neogit<cr>", { desc = "Neogit" })

vim.keymap.set("n", "<leader>gp", function()
  local cwd = vim.fn.getcwd()
  if cwd == vim.env.HOME then
    vim.fn.chdir(vim.fn.stdpath("config"))
  end
  vim.cmd("Git pull")
end, { desc = "Git Pull" })
vim.keymap.set("n", "<leader>grv", "<cmd>Git remote get-url origin<cr>", { desc = "Git Remote" })

-- {
--   "NeogitOrg/neogit",
--   cmd = "Neogit",
--   dependencies = {
--     "nvim-lua/plenary.nvim",
--     {
--       "sindrets/diffview.nvim",
--       cmd = { "DiffviewOpen", "DiffviewFileHistory" },
--     },
--   },
--   opts = {
--   },
-- },
