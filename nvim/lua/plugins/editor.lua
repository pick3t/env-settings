return {
  {
    "kylechui/nvim-surround",
    version = "^3.0.0",
    event = "VeryLazy",
    opts = {},
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },
  {
    "svermeulen/vim-cutlass",
    lazy = false,
    config = function()
      -- Keep your cutlass workflow: d deletes without yanking, m cuts
      vim.keymap.set({ "n", "x" }, "m", "d", { desc = "Cut (cutlass)" })
      vim.keymap.set("n", "mm", "dd", { desc = "Cut line (cutlass)" })
      vim.keymap.set("n", "M", "D", { desc = "Cut to EOL (cutlass)" })
      -- Restore native Vim marks via `gm`
      vim.keymap.set("n", "gm", "m", { desc = "Set mark (native)" })
    end,
  },
  {
    "mg979/vim-visual-multi",
    branch = "master",
    keys = {
      { "<C-n>", mode = { "n", "x" }, desc = "Multi-cursor select word" },
    },
  },
}
