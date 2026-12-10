local ensure_parsers = {
  "bash",
  "c_sharp",
  "css",
  "diff",
  "dockerfile",
  "html",
  "javascript",
  "jsdoc",
  "json",
  "lua",
  "luadoc",
  "markdown",
  "markdown_inline",
  "query",
  "razor",
  "regex",
  "sql",
  "toml",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "xml",
  "yaml",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      ts.setup({})

      vim.api.nvim_create_user_command("TSInstallDefaults", function()
        ts.install(ensure_parsers)
      end, { desc = "Install default C#, TypeScript, and web Treesitter parsers" })
    end,
  },
}
