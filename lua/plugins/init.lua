vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  { src = "https://github.com/saghen/blink.cmp" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
  -- AUTOSORT: START
  "https://github.com/akinsho/bufferline.nvim",
  "https://github.com/andrewferrier/debugprint.nvim",
  "https://github.com/AndrewRadev/linediff.vim",
  "https://github.com/b0o/SchemaStore.nvim",
  "https://github.com/chrisgrieser/nvim-recorder",
  "https://github.com/chrisgrieser/nvim-rip-substitute",
  "https://github.com/danymat/neogen",
  "https://github.com/dmtrKovalenko/fff",
  "https://github.com/folke/flash.nvim",
  "https://github.com/folke/lazydev.nvim",
  "https://github.com/folke/persistence.nvim",
  "https://github.com/folke/snacks.nvim",
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/folke/trouble.nvim",
  "https://github.com/folke/ts-comments.nvim",
  "https://github.com/j-hui/fidget.nvim",
  "https://github.com/kylechui/nvim-surround",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/MagicDuck/grug-far.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mbbill/undotree",
  "https://github.com/monaqa/dial.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
  "https://github.com/NeogitOrg/neogit",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/NMAC427/guess-indent.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-mini/mini.nvim",
  "https://github.com/nvim-treesitter/nvim-treesitter-context",
  "https://github.com/nvim-zh/colorful-winsep.nvim",
  "https://github.com/okuuva/auto-save.nvim",
  "https://github.com/rachartier/tiny-inline-diagnostic.nvim",
  "https://github.com/rafamadriz/friendly-snippets",
  "https://github.com/saghen/blink.lib",
  "https://github.com/sindrets/diffview.nvim",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/tpope/vim-abolish",
  "https://github.com/tpope/vim-fugitive",
  "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
  -- "https://github.com/kevinhwang91/nvim-bqf",
  -- AUTOSORT: END
})

vim.cmd.colorscheme("tokyonight-night")
-- vim.cmd(":hi statusline guibg=NONE")

require("guess-indent").setup({})
require("mini.misc").setup()
MiniMisc.setup_auto_root()
MiniMisc.setup_restore_cursor()
MiniMisc.setup_termbg_sync()

local plugins = {
  "oil",
  "dashboard",
  "snacks",
  "treesitter",
  "lsp",
  "conform",
  "bufferline",
}

local plugins_lazy = {
  "editor",
  "mini",
  "git",
  "dial",
  "fzf",
  "fff",
  "neo-tree",
  "trouble",
}

for _, plugin in ipairs(plugins) do
  require("plugins." .. plugin)
end

Util.on_vim_enter(function()
  for _, plugin in ipairs(plugins_lazy) do
    require("plugins." .. plugin)
  end
end)

-- Open nvim-pack log
vim.api.nvim_create_user_command("NvimPackLog", function()
  vim.cmd.edit(vim.fn.stdpath("state") .. "/nvim-pack.log")
  vim.cmd.normal("Gzz")
end, { desc = "Open nvim-pack log file" })
vim.keymap.set("n", "<localleader>p", function()
  vim.cmd.NvimPackLog()
end, { desc = "Open nvim-pack log" })

-- https://www.reddit.com/r/neovim/comments/1mnsj7u/does_nightlys_new_packnvim_have_a_build_stage/
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("dotvim_pack-changed", { clear = true }),
  callback = function(ev)
    local data = ev.data
    local name = data.spec.name
    local kind = data.kind
    -- vim.print(data)
    if kind == "delete" then
      return
    end

    if name == "nvim-treesitter" then
      vim.notify("nvim-treesitter was updated, running :TSUpdate", vim.log.levels.INFO)
      vim.schedule(function()
        vim.cmd.TSUpdate()
      end)
    elseif name == "blink.cmp" then
      vim.notify("blink.cmp was updated, building", vim.log.levels.INFO)
      vim.schedule(function()
        ---@diagnostic disable-next-line: undefined-field
        require("blink.cmp").build():pwait()
      end)
    elseif name == "fff" then
      if not ev.data.active then
        vim.cmd.packadd("fff")
      end
      require("fff.download").download_or_build_binary()
    end
  end,
})
