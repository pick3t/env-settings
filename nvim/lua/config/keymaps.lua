local map = vim.keymap.set

-- Disable arrow keys in normal/visual/operator-pending modes (preserve your Vim habit)
for _, key in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
  map({ "n", "v", "o" }, key, "<Nop>", { desc = "Disabled arrow key" })
end

-- Move lines up and down
map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<CR>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<CR>==", { desc = "Move line up" })
map("i", "<A-j>", "<Esc><cmd>m .+1<CR>==gi", { desc = "Move line down" })
map("i", "<A-k>", "<Esc><cmd>m .-2<CR>==gi", { desc = "Move line up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<CR>gv=gv", { desc = "Move selection up" })

-- Copy file name / relative path to system clipboard
map("n", "<A-c>", function()
  local name = vim.fn.expand("%:t")
  vim.fn.setreg("+", name)
  vim.notify("Copied filename: " .. name)
end, { desc = "Copy file name" })

map("n", "<leader><A-c>", function()
  local rel = vim.fn.expand("%:.")
  vim.fn.setreg("+", rel)
  vim.notify("Copied relative path: " .. rel)
end, { desc = "Copy relative path" })

-- Close current tab (fixes old invalid <g-t-c>)
map("n", "gtc", "<cmd>tabclose<CR>", { desc = "Close current tab" })

-- Highlight word under cursor without jumping
map("n", "g*", function()
  vim.fn.setreg("/", "\\<" .. vim.fn.expand("<cword>") .. "\\>")
  vim.opt.hlsearch = true
end, { desc = "Highlight word under cursor (no jump)" })

-- Clear search highlight with <Esc>
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Open file under cursor in a vertical split (pairs with native <C-w>f horizontal split)
map("n", "<C-w>F", "<cmd>vertical wincmd f<CR>", { desc = "Open file under cursor (vertical split)" })

-- Resize windows with Ctrl+Shift or Alt+arrows if desired; keep Ctrl+s save
map({ "n", "i", "x" }, "<C-s>", "<cmd>w<CR><Esc>", { desc = "Save file" })

-- Stay in visual mode when indenting
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })
