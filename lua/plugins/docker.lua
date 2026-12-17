return {
  {
    "mfussenegger/nvim-lint",
    ft = { "dockerfile" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        dockerfile = { "hadolint" },
      }

      local function lint_dockerfile(buf)
        if vim.bo[buf].filetype == "dockerfile" and vim.fn.executable("hadolint") == 1 then
          lint.try_lint()
        end
      end

      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("user_docker_lint", { clear = true }),
        callback = function(args)
          lint_dockerfile(args.buf)
        end,
      })

      -- Lint the buffer that triggered lazy-loading immediately
      lint_dockerfile(vim.api.nvim_get_current_buf())
    end,
  },
}
