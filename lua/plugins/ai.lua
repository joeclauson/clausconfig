local state_file = vim.fn.stdpath("state") .. "/ai_tool.txt"

local valid_tools = {
  antigravity = "Antigravity (agy)",
  cursor = "Cursor (cursor-agent)",
}

local function cursor_cmd()
  if vim.fn.executable("cursor-agent") == 1 then
    return { "cursor-agent" }
  end
  if vim.fn.executable("agent") == 1 then
    return { "agent" }
  end
  return { "cursor-agent" }
end

local function read_saved_tool()
  if vim.fn.filereadable(state_file) == 1 then
    local lines = vim.fn.readfile(state_file)
    local saved = lines[1] and vim.trim(lines[1]) or nil
    if saved and valid_tools[saved] then
      return saved
    end
  end
  return nil
end

local function save_tool(name)
  vim.fn.mkdir(vim.fn.fnamemodify(state_file, ":h"), "p")
  vim.fn.writefile({ name }, state_file)
end

local function active_tool()
  -- 1. Session override
  if vim.g.ai_tool and valid_tools[vim.g.ai_tool] then
    return vim.g.ai_tool
  end
  -- 2. Environment variable (e.g. NVIM_AI_TOOL=cursor at work, NVIM_AI_TOOL=antigravity at home)
  local env_tool = vim.env.NVIM_AI_TOOL
  if env_tool and valid_tools[env_tool] then
    vim.g.ai_tool = env_tool
    return env_tool
  end
  -- 3. Persisted per-machine choice from :AISelect / <leader>as
  local saved = read_saved_tool()
  if saved then
    vim.g.ai_tool = saved
    return saved
  end
  -- 4. Auto-detect installed CLI
  if vim.fn.executable("agy") == 1 then
    vim.g.ai_tool = "antigravity"
  elseif vim.fn.executable("cursor-agent") == 1 or vim.fn.executable("agent") == 1 then
    vim.g.ai_tool = "cursor"
  else
    vim.g.ai_tool = "antigravity"
  end
  return vim.g.ai_tool
end

local function select_ai_tool()
  local current = active_tool()
  vim.ui.select({ "antigravity", "cursor" }, {
    prompt = "Select AI CLI (saved for this machine):",
    format_item = function(item)
      local mark = item == current and " (active)" or ""
      return valid_tools[item] .. mark
    end,
  }, function(choice)
    if not choice then
      return
    end
    vim.g.ai_tool = choice
    save_tool(choice)
    vim.notify("AI tool set to " .. valid_tools[choice], vim.log.levels.INFO)
  end)
end

return {
  {
    "folke/sidekick.nvim",
    dependencies = { "folke/snacks.nvim" },
    opts = function()
      return {
        nes = {
          enabled = false,
        },
        copilot = {
          status = {
            enabled = false,
          },
        },
        cli = {
          watch = true, -- Auto-reload buffers when the AI CLI edits files
          mux = {
            enabled = false, -- Direct Neovim terminal works cleanly on Windows
          },
          tools = {
            antigravity = {
              cmd = { "agy" },
            },
            cursor = {
              cmd = cursor_cmd(),
            },
          },
          picker = "snacks",
        },
      }
    end,
    config = function(_, opts)
      require("sidekick").setup(opts)
      vim.api.nvim_create_user_command("AISelect", select_ai_tool, {
        desc = "Select active AI CLI (Antigravity or Cursor) for this machine",
      })
    end,
    keys = {
      {
        "<leader>aa",
        function()
          require("sidekick.cli").toggle({ name = active_tool(), focus = true })
        end,
        desc = "AI: Toggle sidebar",
      },
      {
        "<leader>as",
        select_ai_tool,
        desc = "AI: Select Antigravity / Cursor",
      },
      {
        "<leader>ad",
        function()
          require("sidekick.cli").close({ name = active_tool() })
        end,
        desc = "AI: Close session",
      },
      {
        "<leader>at",
        function()
          require("sidekick.cli").send({ name = active_tool(), msg = "{this}" })
        end,
        mode = { "n", "x" },
        desc = "AI: Send cursor / selection",
      },
      {
        "<leader>af",
        function()
          require("sidekick.cli").send({ name = active_tool(), msg = "{file}" })
        end,
        desc = "AI: Send current file",
      },
      {
        "<leader>av",
        function()
          require("sidekick.cli").send({ name = active_tool(), msg = "{selection}" })
        end,
        mode = { "x" },
        desc = "AI: Send visual selection",
      },
      {
        "<leader>ap",
        function()
          require("sidekick.cli").prompt({
            cb = function(_, text)
              if text then
                require("sidekick.cli").send({ name = active_tool(), text = text })
              end
            end,
          })
        end,
        mode = { "n", "x" },
        desc = "AI: Select prompt",
      },
      {
        "<C-.>",
        function()
          require("sidekick.cli").toggle({ name = active_tool(), focus = true })
        end,
        mode = { "n", "t", "i", "x" },
        desc = "AI: Toggle sidebar",
      },
    },
  },
}
