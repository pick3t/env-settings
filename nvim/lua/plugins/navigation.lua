return {
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    ---@type Flash.Config
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    },
  },
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "Oil",
    keys = {
      { "-", "<cmd>Oil<CR>", desc = "Open parent directory (Oil)" },
    },
    opts = {
      default_file_explorer = false, -- keep snacks.explorer as default; use `-` for Oil anytime
      view_options = {
        show_hidden = true,
      },
      keymaps = {
        ["q"] = "actions.close",
        ["<C-v>"] = { "actions.select", opts = { vertical = true }, desc = "Open in vertical split" },
        ["<C-s>"] = { "actions.select", opts = { horizontal = true }, desc = "Open in horizontal split" },
        ["<C-h>"] = false, -- keep <C-h> for left-window navigation
      },
    },
  },
  {
    "yorickpeterse/nvim-window",
    keys = {
      -- Narrowed to Normal mode only (fixes old recursive `map` overriding `,` in Visual/Operator modes)
      { ",", function() require("nvim-window").pick() end, mode = "n", desc = "Pick window" },
    },
    opts = {
      normal_hl = "BlackOnLightYellow",
      hint_hl = "Bold",
      border = "none",
    },
  },
}
