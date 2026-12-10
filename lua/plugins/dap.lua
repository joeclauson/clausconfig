return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      {
        "rcarriga/nvim-dap-ui",
        dependencies = { "nvim-neotest/nvim-nio" },
        opts = {},
      },
      {
        "theHamsta/nvim-dap-virtual-text",
        opts = {},
      },
    },
    keys = {
      { "<F5>", function() require("dap").continue() end, desc = "Debug: Start / Continue" },
      { "<F10>", function() require("dap").step_over() end, desc = "Debug: Step over" },
      { "<F11>", function() require("dap").step_into() end, desc = "Debug: Step into" },
      { "<F12>", function() require("dap").step_out() end, desc = "Debug: Step out" },
      { "<leader>dc", function() require("dap").continue() end, desc = "Start / Continue" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      {
        "<leader>dB",
        function()
          require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
        end,
        desc = "Conditional breakpoint",
      },
      { "<leader>do", function() require("dap").step_over() end, desc = "Step over" },
      { "<leader>di", function() require("dap").step_into() end, desc = "Step into" },
      { "<leader>dO", function() require("dap").step_out() end, desc = "Step out" },
      { "<leader>dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL" },
      { "<leader>dl", function() require("dap").run_last() end, desc = "Run last" },
      { "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
      { "<leader>de", function() require("dapui").eval() end, mode = { "n", "v" }, desc = "Evaluate expression" },
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- Breakpoint icons
      vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
      vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
      vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticInfo", linehl = "Visual" })

      -- Auto-open/close DAP UI with debug sessions
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end

      local mason_packages = vim.fn.stdpath("data") .. "/mason/packages"

      -- ======================================================================
      -- C# / .NET Debugging (netcoredbg)
      -- ======================================================================
      local netcoredbg_exe = mason_packages
        .. "/netcoredbg/netcoredbg/"
        .. (vim.fn.has("win32") == 1 and "netcoredbg.exe" or "netcoredbg")
      if vim.fn.filereadable(netcoredbg_exe) == 0 then
        netcoredbg_exe = vim.fn.exepath("netcoredbg")
      end

      dap.adapters.coreclr = {
        type = "executable",
        command = netcoredbg_exe,
        args = { "--interpreter=vscode" },
      }
      dap.adapters.netcoredbg = dap.adapters.coreclr

      local function pick_dotnet_dll()
        local cwd = vim.fn.getcwd()
        local dlls = vim.fn.globpath(cwd, "**/bin/Debug/**/*.dll", false, true)
        local filtered = vim.tbl_filter(function(path)
          return not path:match("ref[/\\]") and not path:match("obj[/\\]")
        end, dlls)
        if #filtered == 1 then
          return filtered[1]
        end
        return vim.fn.input("Path to DLL: ", cwd .. "/bin/Debug/", "file")
      end

      dap.configurations.cs = {
        {
          type = "coreclr",
          name = "Launch .NET DLL",
          request = "launch",
          program = pick_dotnet_dll,
          cwd = "${workspaceFolder}",
          stopAtEntry = false,
        },
        {
          type = "coreclr",
          name = "Attach to .NET Process",
          request = "attach",
          processId = require("dap.utils").pick_process,
        },
      }

      -- ======================================================================
      -- TypeScript / JavaScript Debugging (js-debug-adapter)
      -- ======================================================================
      local js_debug_server = mason_packages .. "/js-debug-adapter/js-debug/src/dapDebugServer.js"

      for _, adapter in ipairs({ "pwa-node", "pwa-chrome" }) do
        dap.adapters[adapter] = {
          type = "server",
          host = "127.0.0.1",
          port = "${port}",
          executable = {
            command = "node",
            args = { js_debug_server, "${port}", "127.0.0.1" },
          },
        }
      end

      for _, lang in ipairs({ "typescript", "javascript", "typescriptreact", "javascriptreact" }) do
        dap.configurations[lang] = {
          {
            type = "pwa-node",
            request = "launch",
            name = "Launch current file (Node)",
            program = "${file}",
            cwd = "${workspaceFolder}",
            sourceMaps = true,
            skipFiles = { "<node_internals>/**", "**/node_modules/**" },
          },
          {
            type = "pwa-node",
            request = "attach",
            name = "Attach to Node process",
            processId = require("dap.utils").pick_process,
            cwd = "${workspaceFolder}",
            sourceMaps = true,
            skipFiles = { "<node_internals>/**", "**/node_modules/**" },
          },
          {
            type = "pwa-chrome",
            request = "launch",
            name = "Launch Chrome against localhost:3000",
            url = function()
              return vim.fn.input("URL: ", "http://localhost:3000")
            end,
            webRoot = "${workspaceFolder}",
            sourceMaps = true,
          },
        }
      end
    end,
  },
}
