return {
  {
    "GustavEikaas/easy-dotnet.nvim",
    ft = { "cs", "razor", "xml" },
    cmd = "Dotnet",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "folke/snacks.nvim",
      "saghen/blink.cmp",
    },
    opts = function()
      local mason_netcoredbg = vim.fn.stdpath("data")
        .. "/mason/packages/netcoredbg/netcoredbg/"
        .. (vim.fn.has("win32") == 1 and "netcoredbg.exe" or "netcoredbg")
      local netcoredbg_bin = vim.fn.filereadable(mason_netcoredbg) == 1 and mason_netcoredbg
        or vim.fn.exepath("netcoredbg")

      return {
        picker = "snacks",
        auto_bootstrap_namespace = {
          type = "file_scoped",
          enabled = true,
        },
        lsp = {
          enabled = true,
          roslynator_enabled = true,
          easy_dotnet_analyzer_enabled = true,
          easy_dotnet_extension_enabled = true,
          enhanced_rename = true,
          create_type_from_usage = true,
          restart_roslyn_on_branch_change = true,
          config = {
            capabilities = require("blink.cmp").get_lsp_capabilities(),
            settings = {
              ["csharp|background_analysis"] = {
                dotnet_analyzer_diagnostics_scope = "fullSolution",
                dotnet_compiler_diagnostics_scope = "fullSolution",
              },
              ["csharp|inlay_hints"] = {
                csharp_enable_inlay_hints_for_implicit_object_creation = true,
                csharp_enable_inlay_hints_for_implicit_variable_types = true,
                csharp_enable_inlay_hints_for_lambda_parameter_types = true,
                csharp_enable_inlay_hints_for_types = false,
                dotnet_enable_inlay_hints_for_indexer_parameters = true,
                dotnet_enable_inlay_hints_for_literal_parameters = true,
                dotnet_enable_inlay_hints_for_object_creation_parameters = true,
                dotnet_enable_inlay_hints_for_other_parameters = true,
                dotnet_enable_inlay_hints_for_parameters = true,
                dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
                dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
                dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
              },
              ["csharp|code_lens"] = {
                dotnet_enable_references_code_lens = true,
                dotnet_enable_tests_code_lens = true,
              },
              ["csharp|completion"] = {
                dotnet_provide_regex_completions = true,
                dotnet_show_completion_items_from_unimported_namespaces = true,
                dotnet_show_name_completion_suggestions = true,
              },
              ["csharp|symbol_search"] = {
                dotnet_search_reference_assemblies = true,
              },
            },
          },
        },
        debugger = {
          bin_path = netcoredbg_bin ~= "" and netcoredbg_bin or nil,
          auto_register_dap = false,
        },
        test_runner = {
          viewmode = "float",
          neotest_integration = true,
        },
      }
    end,
    keys = {
      { "<leader>nn", "<cmd>Dotnet<CR>", desc = ".NET: Command menu" },
      { "<leader>nb", "<cmd>Dotnet build<CR>", desc = ".NET: Build" },
      { "<leader>nr", "<cmd>Dotnet run<CR>", desc = ".NET: Run" },
      { "<leader>nt", "<cmd>Dotnet testrunner<CR>", desc = ".NET: Test runner" },
      { "<leader>np", "<cmd>Dotnet project view<CR>", desc = ".NET: Project view" },
      { "<leader>ns", "<cmd>Dotnet secrets<CR>", desc = ".NET: User secrets" },
      { "<leader>nR", "<cmd>Dotnet restore<CR>", desc = ".NET: Restore" },
      { "<leader>nc", "<cmd>Dotnet clean<CR>", desc = ".NET: Clean" },
      { "<leader>nu", "<cmd>Dotnet lsp fixusings<CR>", desc = ".NET: Remove unnecessary usings" },
      { "<leader>nT", "<cmd>Dotnet solution select<CR>", desc = ".NET: Select solution" },
      { "<leader>nL", "<cmd>lsp restart easy_dotnet<CR>", desc = ".NET: Restart Roslyn LSP" },
    },
  },
}
