return {
  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      variant = "default", -- "default" | "light" | "auto"
      transparent = false,
      italic_comments = false,
      hide_fillchars = false,
      terminal_colors = true,
      cache = false,
    },
    config = function(_, opts)
      require("cyberdream").setup(opts)
      vim.cmd.colorscheme("cyberdream")
    end,
  },
  {
    "sainnhe/gruvbox-material",
    lazy = false,
    priority = 999,
    init = function()
      vim.g.gruvbox_material_foreground = "original"
      vim.g.gruvbox_material_enable_italic = 1
      vim.g.gruvbox_material_dim_inactive_windows = 1
      vim.g.gruvbox_material_disable_italic_comment = 1
    end,
  },
}
