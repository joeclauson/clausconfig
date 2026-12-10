local function js_formatter(bufnr)
  local has_biome = vim.fs.find({ "biome.json", "biome.jsonc" }, {
    upward = true,
    path = vim.api.nvim_buf_get_name(bufnr),
  })[1]
  if has_biome then
    return { "biome" }
  end
  return { "prettierd", "prettier", stop_after_first = true }
end

return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre", "BufWritePost" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = { "n", "v" },
        desc = "Format buffer / selection",
      },
      {
        "<leader>uf",
        function()
          vim.g.disable_autoformat = not vim.g.disable_autoformat
          vim.notify(
            "Format on save " .. (vim.g.disable_autoformat and "disabled" or "enabled"),
            vim.log.levels.INFO
          )
        end,
        desc = "Toggle format on save",
      },
    },
    opts = {
      formatters = {
        -- Invoke Mason's csharpier directly to avoid conform's slow `dotnet csharpier --version` probe
        csharpier = {
          command = "csharpier",
          args = { "format", "--stdin-path", "$FILENAME" },
          stdin = true,
        },
      },
      formatters_by_ft = {
        cs = { "csharpier" },
        javascript = js_formatter,
        javascriptreact = js_formatter,
        typescript = js_formatter,
        typescriptreact = js_formatter,
        json = js_formatter,
        jsonc = js_formatter,
        css = js_formatter,
        scss = js_formatter,
        html = js_formatter,
        markdown = { "prettierd", "prettier", stop_after_first = true },
        yaml = { "prettierd", "prettier", stop_after_first = true },
        lua = { "stylua" },
      },
      -- Asynchronous formatting after save so saving never freezes the UI
      format_after_save = function(bufnr)
        if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
          return
        end
        return {
          lsp_format = "fallback",
        }
      end,
    },
  },
}
