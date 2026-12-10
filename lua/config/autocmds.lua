local autocmd = vim.api.nvim_create_autocmd
local augroup = function(name)
  return vim.api.nvim_create_augroup("user_" .. name, { clear = true })
end

-- Highlight on yank
autocmd("TextYankPost", {
  group = augroup("highlight_yank"),
  callback = function()
    vim.hl.on_yank({ timeout = 200 })
  end,
})

-- Auto-equalize splits when terminal window is resized
autocmd("VimResized", {
  group = augroup("resize_splits"),
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
})

-- Restore cursor to last known position when opening a file
autocmd("BufReadPost", {
  group = augroup("last_loc"),
  callback = function(event)
    local exclude = { "gitcommit", "gitrebase" }
    local buf = event.buf
    if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].last_loc_done then
      return
    end
    vim.b[buf].last_loc_done = true
    local mark = vim.api.nvim_buf_get_mark(buf, '"')
    local lcount = vim.api.nvim_buf_line_count(buf)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Close auxiliary buffers with 'q'
autocmd("FileType", {
  group = augroup("close_with_q"),
  pattern = {
    "checkhealth",
    "help",
    "lspinfo",
    "man",
    "notify",
    "qf",
    "startuptime",
    "neotest-output",
    "neotest-output-panel",
    "neotest-summary",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = event.buf, silent = true, desc = "Close window" })
  end,
})

-- C# / .NET 4-space indentation convention (overridden if .editorconfig is present)
autocmd("FileType", {
  group = augroup("csharp_indent"),
  pattern = { "cs", "razor", "xml" },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
  end,
})

-- Enable native Neovim 0.12 Treesitter highlighting, folds, and indentation
autocmd("FileType", {
  group = augroup("treesitter_start"),
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)
    if not lang then
      return
    end
    if not pcall(vim.treesitter.language.add, lang) then
      return
    end
    pcall(vim.treesitter.start, args.buf, lang)
    if vim.treesitter.query.get(lang, "folds") then
      vim.wo[0][0].foldmethod = "expr"
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    end
    if vim.treesitter.query.get(lang, "indents") then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

-- Open local Neovim cheatsheet / README.md in a split (close with 'q')
vim.api.nvim_create_user_command("Cheatsheet", function()
  local readme = vim.fn.stdpath("config") .. "/README.md"
  vim.cmd("vsplit " .. vim.fn.fnameescape(readme))
  local buf = vim.api.nvim_get_current_buf()
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = "wipe"
  vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = buf, silent = true, desc = "Close cheatsheet" })
end, { desc = "Open Neovim keymaps & commands cheatsheet" })

-- Standard buffer-local LSP keymaps on attach
autocmd("LspAttach", {
  group = augroup("lsp_attach"),
  callback = function(event)
    local buf = event.buf
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = "LSP: " .. desc })
    end

    local picker_or = function(picker_fn, fallback_fn)
      return function()
        if _G.Snacks and Snacks.picker and Snacks.picker[picker_fn] then
          Snacks.picker[picker_fn]()
        else
          fallback_fn()
        end
      end
    end

    map("n", "gd", picker_or("lsp_definitions", vim.lsp.buf.definition), "Goto definition")
    map("n", "gD", picker_or("lsp_declarations", vim.lsp.buf.declaration), "Goto declaration")
    map("n", "gr", picker_or("lsp_references", vim.lsp.buf.references), "References")
    map("n", "gi", picker_or("lsp_implementations", vim.lsp.buf.implementation), "Goto implementation")
    map("n", "gy", picker_or("lsp_type_definitions", vim.lsp.buf.type_definition), "Goto type definition")
    map("n", "K", vim.lsp.buf.hover, "Hover documentation")
    map("n", "gK", vim.lsp.buf.signature_help, "Signature help")
    map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")

    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
    map("n", "<leader>cs", picker_or("lsp_symbols", vim.lsp.buf.document_symbol), "Document symbols")
    map("n", "<leader>cS", picker_or("lsp_workspace_symbols", vim.lsp.buf.workspace_symbol), "Workspace symbols")
    map("n", "<leader>cl", vim.lsp.codelens.run, "Run code lens")
    map("n", "<leader>cL", vim.lsp.codelens.refresh, "Refresh code lens")

    -- Auto-enable inlay hints if supported by the attached server
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = buf })
    end
  end,
})
