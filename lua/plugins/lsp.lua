return {
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonUpdate", "MasonLog" },
    opts = {
      ui = {
        border = "rounded",
      },
    },
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    cmd = { "MasonToolsInstall", "MasonToolsInstallSync", "MasonToolsUpdate", "MasonToolsClean" },
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        -- C# / .NET (Roslyn LSP is managed by easy-dotnet.nvim)
        "csharpier",
        "netcoredbg",
        -- TypeScript / JS / Web
        "vtsls",
        "eslint-lsp",
        "tailwindcss-language-server",
        "json-lsp",
        "html-lsp",
        "css-lsp",
        "js-debug-adapter",
        "prettierd",
        "prettier",
        -- Docker & YAML
        "dockerfile-language-server",
        "docker-compose-language-service",
        "yaml-language-server",
        "hadolint",
        -- Lua & Treesitter CLI
        "lua-language-server",
        "stylua",
        "tree-sitter-cli",
      },
      run_on_start = false, -- Avoid surprise background installs during headless runs; use :MasonToolsInstall
    },
  },

  {
    "b0o/SchemaStore.nvim",
    lazy = true,
  },

  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp",
      "b0o/SchemaStore.nvim",
    },
    config = function()
      -- Merge blink.cmp capabilities globally for all Neovim 0.12 native LSP servers
      local capabilities = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      -- TypeScript / JavaScript (vtsls)
      vim.lsp.config("vtsls", {
        settings = {
          complete_function_calls = true,
          vtsls = {
            enableMoveToFileCodeAction = true,
            autoUseWorkspaceTsdk = true,
            experimental = {
              maxInlayHintLength = 30,
              completion = {
                enableServerSideFuzzyMatch = true,
              },
            },
          },
          typescript = {
            updateImportsOnFileMove = { enabled = "always" },
            suggest = {
              completeFunctionCalls = true,
            },
            inlayHints = {
              enumMemberValues = { enabled = true },
              functionLikeReturnTypes = { enabled = true },
              parameterNames = { enabled = "literals" },
              parameterTypes = { enabled = true },
              propertyDeclarationTypes = { enabled = true },
              variableTypes = { enabled = false },
            },
          },
          javascript = {
            updateImportsOnFileMove = { enabled = "always" },
            suggest = {
              completeFunctionCalls = true,
            },
            inlayHints = {
              enumMemberValues = { enabled = true },
              functionLikeReturnTypes = { enabled = true },
              parameterNames = { enabled = "literals" },
              parameterTypes = { enabled = true },
              propertyDeclarationTypes = { enabled = true },
              variableTypes = { enabled = false },
            },
          },
        },
        on_attach = function(client, bufnr)
          local function ts_cmd(command, title)
            return function()
              client:exec_cmd({
                title = title,
                command = command,
                arguments = { vim.api.nvim_buf_get_name(bufnr) },
              }, { bufnr = bufnr })
            end
          end

          vim.keymap.set("n", "<leader>co", ts_cmd("_typescript.organizeImports", "Organize Imports"), {
            buffer = bufnr,
            desc = "TS: Organize imports",
          })
          vim.keymap.set("n", "<leader>cM", ts_cmd("typescript.addMissingImports", "Add Missing Imports"), {
            buffer = bufnr,
            desc = "TS: Add missing imports",
          })
          vim.keymap.set("n", "<leader>cu", ts_cmd("typescript.removeUnusedImports", "Remove Unused Imports"), {
            buffer = bufnr,
            desc = "TS: Remove unused imports",
          })
          vim.keymap.set("n", "<leader>cD", ts_cmd("typescript.fixAll", "Fix All Diagnostics"), {
            buffer = bufnr,
            desc = "TS: Fix all diagnostics",
          })
          vim.keymap.set("n", "<leader>cV", function()
            client:exec_cmd({
              title = "Select TypeScript Version",
              command = "typescript.selectTypeScriptVersion",
              arguments = { vim.api.nvim_buf_get_name(bufnr) },
            }, { bufnr = bufnr })
          end, {
            buffer = bufnr,
            desc = "TS: Select TypeScript version",
          })
        end,
      })

      -- ESLint LSP
      vim.lsp.config("eslint", {
        settings = {
          workingDirectories = { mode = "auto" },
        },
        on_attach = function(_, bufnr)
          vim.keymap.set("n", "<leader>ce", "<cmd>LspEslintFixAll<CR>", {
            buffer = bufnr,
            desc = "ESLint: Fix all",
          })
        end,
      })

      -- JSON with SchemaStore (package.json, tsconfig.json, appsettings.json, etc.)
      vim.lsp.config("jsonls", {
        settings = {
          json = {
            schemas = require("schemastore").json.schemas(),
            validate = { enable = true },
          },
        },
      })

      -- YAML with SchemaStore (excludes yaml.docker-compose so docker_compose_language_service handles Compose files)
      vim.lsp.config("yamlls", {
        filetypes = { "yaml", "yaml.gitlab", "yaml.helm-values" },
        settings = {
          yaml = {
            schemaStore = {
              enable = false,
              url = "",
            },
            schemas = require("schemastore").yaml.schemas(),
          },
        },
      })

      -- Lua
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            workspace = { checkThirdParty = false },
            telemetry = { enable = false },
            hint = { enable = true },
          },
        },
      })

      require("mason-lspconfig").setup({
        ensure_installed = {
          "vtsls",
          "eslint",
          "tailwindcss",
          "jsonls",
          "html",
          "cssls",
          "dockerls",
          "docker_compose_language_service",
          "yamlls",
          "lua_ls",
        },
        automatic_enable = true,
      })
    end,
  },
}
