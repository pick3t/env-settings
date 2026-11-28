return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map("n", "]h", function()
          if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
          else
            gs.nav_hunk("next")
          end
        end, "Next Git hunk")

        map("n", "[h", function()
          if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
          else
            gs.nav_hunk("prev")
          end
        end, "Prev Git hunk")

        map("n", "<leader>gp", gs.preview_hunk, "Preview Git hunk")
        map("n", "<leader>gs", gs.stage_hunk, "Stage Git hunk")
        map("n", "<leader>gr", gs.reset_hunk, "Reset Git hunk")
        map("v", "<leader>gs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage selection")
        map("v", "<leader>gr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset selection")
        map("n", "<leader>gS", gs.stage_buffer, "Stage buffer")
        map("n", "<leader>gu", gs.undo_stage_hunk, "Undo stage hunk")
        map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Git blame line")
        map("n", "<leader>gd", gs.diffthis, "Git diff this")
      end,
    },
  },
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gtabedit", "Gclog", "Gread", "Gwrite" },
    keys = {
      { "<leader>gG", "<cmd>Git<CR>", desc = "Fugitive Git status" },
    },
    init = function()
      local group = vim.api.nvim_create_augroup("user_fugitive", { clear = true })
      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "FugitiveIndex",
        callback = function(ev)
          vim.keymap.set("n", "dt", ":Gtabedit <Plug><cfile><Bar>Gdiffsplit<CR>", { buffer = ev.buf, remap = true, desc = "Fugitive tab diff" })
          vim.keymap.set("n", "dt!", ":Gtabedit <Plug><cfile><Bar>Gvdiffsplit!<CR>", { buffer = ev.buf, remap = true, desc = "Fugitive tab vdiff!" })
        end,
      })
      vim.api.nvim_create_autocmd("DirChanged", {
        group = group,
        callback = function()
          if vim.fn.exists("*FugitiveGitDir") == 1 then
            vim.fn.FugitiveGitDir()
          end
        end,
      })
    end,
  },
}
