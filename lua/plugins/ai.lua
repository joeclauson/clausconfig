return {
  {
    "folke/sidekick.nvim",
    dependencies = { "folke/snacks.nvim" },
    opts = {
      -- Disable Copilot NES & status tracking since we are using Antigravity (agy) CLI
      nes = {
        enabled = false,
      },
      copilot = {
        status = {
          enabled = false,
        },
      },
      cli = {
        watch = true, -- Auto-reload buffers when agy edits files
        mux = {
          enabled = false, -- Direct Neovim terminal works cleanly on Windows
        },
        tools = {
          antigravity = {
            cmd = { "agy" },
          },
        },
        picker = "snacks",
      },
    },
    keys = {
      {
        "<leader>aa",
        function()
          require("sidekick.cli").toggle({ name = "antigravity", focus = true })
        end,
        desc = "AI: Toggle Antigravity (agy)",
      },
      {
        "<leader>as",
        function()
          require("sidekick.cli").select({ filter = { installed = true } })
        end,
        desc = "AI: Select CLI tool",
      },
      {
        "<leader>ad",
        function()
          require("sidekick.cli").close()
        end,
        desc = "AI: Close CLI session",
      },
      {
        "<leader>at",
        function()
          require("sidekick.cli").send({ name = "antigravity", msg = "{this}" })
        end,
        mode = { "n", "x" },
        desc = "AI: Send cursor / selection to agy",
      },
      {
        "<leader>af",
        function()
          require("sidekick.cli").send({ name = "antigravity", msg = "{file}" })
        end,
        desc = "AI: Send current file to agy",
      },
      {
        "<leader>av",
        function()
          require("sidekick.cli").send({ name = "antigravity", msg = "{selection}" })
        end,
        mode = { "x" },
        desc = "AI: Send visual selection to agy",
      },
      {
        "<leader>ap",
        function()
          require("sidekick.cli").prompt({
            cb = function(_, text)
              if text then
                require("sidekick.cli").send({ name = "antigravity", text = text })
              end
            end,
          })
        end,
        mode = { "n", "x" },
        desc = "AI: Select prompt for agy",
      },
      {
        "<C-.>",
        function()
          require("sidekick.cli").toggle({ name = "antigravity", focus = true })
        end,
        mode = { "n", "t", "i", "x" },
        desc = "AI: Toggle Antigravity (agy)",
      },
    },
  },
}
