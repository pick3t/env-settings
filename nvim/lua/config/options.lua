local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation (4 spaces)
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Encoding (properly detects Chinese GB encodings before latin1 fallback)
opt.fileencodings = { "ucs-bom", "utf-8", "gb18030", "gbk", "gb2312", "latin1" }

-- Appearance & layout
opt.termguicolors = true
opt.background = "dark"
opt.colorcolumn = "120"
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 5
opt.sidescrolloff = 8
opt.splitright = true
opt.splitbelow = true
opt.laststatus = 3

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Editing & persistence
opt.clipboard = "unnamedplus"
opt.undofile = true
opt.backup = false
opt.writebackup = false
opt.updatetime = 250
opt.timeoutlen = 300

-- Folding (open by default; use zc/zo/zM/zR when needed)
opt.foldenable = true
opt.foldlevel = 99
opt.foldlevelstart = 99
vim.g.xml_syntax_folding = 1
