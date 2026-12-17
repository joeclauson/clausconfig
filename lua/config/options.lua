local opt = vim.opt

-- Ensure Mason's bin directory is always on PATH (needed for tree-sitter CLI, formatters, etc.)
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
local sep = vim.fn.has("win32") == 1 and ";" or ":"
if not (vim.env.PATH or ""):find(mason_bin, 1, true) then
  vim.env.PATH = mason_bin .. sep .. (vim.env.PATH or "")
end

-- Line numbers & UI
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.showmode = false
opt.laststatus = 3
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.winborder = "rounded"
opt.pumheight = 12
opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}

-- Indentation defaults (overridden per-filetype in autocmds.lua and by .editorconfig)
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.smartindent = true
opt.shiftround = true

-- Wrapping & whitespace
opt.wrap = false
opt.linebreak = true
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"

-- Splits
opt.splitright = true
opt.splitbelow = true
opt.splitkeep = "screen"

-- Files, undo & clipboard
opt.clipboard = "unnamedplus"
opt.undofile = true
opt.undolevels = 10000
opt.swapfile = false
opt.backup = false
opt.confirm = true
opt.autoread = true

-- Responsiveness & input
opt.mouse = "a"
opt.updatetime = 250
opt.timeoutlen = 300
opt.completeopt = { "menu", "menuone", "noselect" }

-- Folding (treesitter folds enabled per buffer in autocmds.lua)
opt.foldenable = true
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Use ripgrep for :grep
if vim.fn.executable("rg") == 1 then
  opt.grepprg = "rg --vimgrep --smart-case"
  opt.grepformat = "%f:%l:%c:%m"
end

-- Diagnostics
vim.diagnostic.config({
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  virtual_text = {
    spacing = 4,
    source = "if_many",
    prefix = "●",
  },
  float = {
    border = "rounded",
    source = true,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.HINT] = " ",
      [vim.diagnostic.severity.INFO] = " ",
    },
  },
})

-- Recognize .NET project/solution XML files and Docker Compose files
vim.filetype.add({
  extension = {
    csproj = "xml",
    fsproj = "xml",
    props = "xml",
    targets = "xml",
    slnx = "xml",
    razor = "razor",
    cshtml = "razor",
  },
  filename = {
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["compose.yaml"] = "yaml.docker-compose",
  },
  pattern = {
    [".*/docker%-compose%..*%.ya?ml"] = "yaml.docker-compose",
    [".*/compose%..*%.ya?ml"] = "yaml.docker-compose",
  },
})
