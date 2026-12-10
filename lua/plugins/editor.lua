require("neogen").setup({})
require("nvim-surround").setup()
require("ts-comments").setup()

-- nvim-surround highlight # https://github.com/kylechui/nvim-surround/discussions/433
vim.api.nvim_set_hl(0, "NvimSurroundHighlight", { link = "IncSearch", default = true, force = true })

-- ------------------------------------------------------------------- autopairs
if vim.g.pairs == "autopairs" then
  vim.pack.add({ "https://github.com/windwp/nvim-autopairs" })
  require("nvim-autopairs").setup()
end

-- ----------------------------------------------------------------------- flash
-- or https://github.com/ggandor/leap.nvim
---@type Flash.Config
require("flash").setup({ modes = { char = { enabled = false } } })
-- stylua: ignore start
vim.keymap.set({ "n", "o" }, "s", function() require("flash").jump() end, { desc = "Flash" })
vim.keymap.set({ "n", "o" }, "S", function() require("flash").treesitter() end, { desc = "Flash Treesitter" })
vim.keymap.set("o", "r", function() require("flash").remote() end, { desc = "Remote Flash" })
vim.keymap.set({ "o", "x" }, "R", function() require("flash").treesitter_search() end, { desc = "Treesitter Search" })
vim.keymap.set("c", "<c-s>", function() require("flash").toggle() end, { desc = "Toggle Flash Search" })
-- stylua: ignore end
vim.keymap.set({ "n", "x", "o" }, "<C-Space>", function()
  require("flash").treesitter({
    actions = {
      ["<C-Space>"] = "next",
      ["<BS>"] = "prev",
    },
  })
end, { desc = "Treesitter Incremental Selection" })

-- -------------------------------------------------------------------- undotree
vim.keymap.set("n", "<F5>", vim.cmd.UndotreeToggle)

if vim.g.folds == "origami" then
  vim.pack.add({ "https://github.com/chrisgrieser/nvim-origami" })
  require("origami").setup()
end

-- -------------------------------------------------------------------- recorder
---@diagnostic disable-next-line: missing-fields
-- FIXME: disabled to prevent multicursor Q mapping conflict
-- require("recorder").setup({
--   ---@diagnostic disable-next-line: missing-fields
--   mapping = {
--     addBreakPoint = "||",
--   },
-- })

-- -------------------------------------------------------------- rip-substitute
require("rip-substitute").setup()
vim.keymap.set({ "n", "x" }, "<localleader>s", function()
  require("rip-substitute").sub()
end)

-- --------------------------------------------------------------------- abolish
vim.keymap.set("n", "<localleader>S", ":%S/g<Left>", { desc = "Abolish Substitute" })

-- -------------------------------------------------------------------- grug-far
require("grug-far").setup()

vim.keymap.set({ "n", "x" }, "<leader>sr", function()
  local ext = vim.bo.buftype == "" and vim.fn.expand("%:e")
  require("grug-far").open({
    transient = true,
    prefills = {
      filesFilter = ext and ext ~= "" and "*." .. ext or nil,
    },
  })
end, { desc = "Search and Replace" })

vim.keymap.set({ "n", "v" }, "<localleader>r", function()
  require("grug-far").with_visual_selection({ prefills = { paths = vim.fn.expand("%") } })
end, { desc = "Search and Replace Current File" })

-- ------------------------------------------------------------------- auto-save
require("auto-save").setup({
  enabled = false,
  debounce_delay = 250,
  -- condition = function()
  --   return vim.b.autosave
  -- end,
})
vim.keymap.set("n", "<leader>ua", "<cmd>ASToggle<cr>")

local group = vim.api.nvim_create_augroup("dotvim_autosave", {})
vim.api.nvim_create_autocmd("User", {
  pattern = "AutoSaveEnable",
  group = group,
  callback = function()
    vim.notify("Enabled AutoSave", vim.log.levels.INFO, { title = "AutoSave" })
  end,
})
vim.api.nvim_create_autocmd("User", {
  pattern = "AutoSaveDisable",
  group = group,
  callback = function()
    vim.notify("Disabled AutoSave", vim.log.levels.WARN, { title = "AutoSave" })
  end,
})

-- vim.keymap.set("n", "<leader>ua", function()
--   vim.b.autosave = not vim.b.autosave
--   if vim.b.autosave then
--     vim.notify("Disabled AutoSave", vim.log.levels.WARN, { title = "AutoSave" })
--   else
--     vim.notify("Enabled AutoSave", vim.log.levels.INFO, { title = "AutoSave" })
--   end
-- end)

-- ------------------------------------------------------------- colorful-winsep
require("colorful-winsep").setup({
  indicator_for_2wins = {
    animate = {
      enabled = false,
    },
    symbols = {
      start_left = "",
      end_left = "",
      start_down = "",
      end_down = "",
      start_up = "",
      end_up = "",
      start_right = "",
      end_right = "",
    },
  },
})

-- ------------------------------------------------------------------ debugprint
require("debugprint").setup({
  display_counter = false,
  filetypes = {
    ["sh"] = {
      location = '$(basename "$0"):${LINENO}',
    },
  },
})
