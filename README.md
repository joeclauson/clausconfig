# Neovim Configuration (C# / .NET & TypeScript)

Standalone **Neovim 0.12+** configuration using `lazy.nvim` (no distro/LazyVim), `github_dark_colorblind` (deuteranopia/protanopia-friendly dark theme), native `vim.lsp.config`, `blink.cmp`, `snacks.nvim`, `conform.nvim`, `nvim-dap`, `neotest`, and `sidekick.nvim` (for Antigravity `agy` or Cursor CLI).

- **Leader key:** `<Space>`
- **Local leader:** `\`
- **In-editor discovery:** Press `<Space>` and pause for `which-key`, press `<leader>?` for buffer-local keymaps, press `<leader>sk` to fuzzy-search all keymaps, or run `:Cheatsheet` (or `<leader>sC`) to open this guide inside Neovim.

---

## Installation

### Prerequisites

- **Neovim** `>= 0.12.0`
- **Git**, **ripgrep (`rg`)**, **fd**, and a **C compiler** (`gcc` or `clang`) for Treesitter parsers
- **.NET SDK** (for C# / Roslyn / `easy-dotnet`) and **Node.js / npm** (for TypeScript / `vtsls` / ESLint / Prettier)
- A **Nerd Font** configured in your terminal
- *(Optional)* **Antigravity CLI (`agy`)** or **Cursor CLI (`cursor-agent` / `agent`)** on `PATH` for `<leader>a*` AI sidebar commands

### Setup

1. Back up any existing Neovim config and clone this repository:
   - **Windows (PowerShell):**
     ```powershell
     git clone https://github.com/joeclauson/clausconfig.git "$env:LOCALAPPDATA\nvim"
     ```
   - **macOS / Linux:**
     ```bash
     git clone https://github.com/joeclauson/clausconfig.git ~/.config/nvim
     ```
2. Launch Neovim (`nvim`) so `lazy.nvim` installs all plugins automatically.
3. Install language servers, formatters, debuggers, and `tree-sitter-cli`:
   ```vim
   :MasonToolsInstall
   ```
4. Once Mason finishes, install the Treesitter parsers:
   ```vim
   :TSInstallDefaults
   ```
5. *(Optional)* On first use of `:Dotnet`, install the companion server tool if prompted (`dotnet tool install -g EasyDotnet`).

---

## Navigation, Windows & Buffers

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<Esc>` | Normal | Clear search highlights |
| `<C-s>` | Normal, Insert, Visual | Save file |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Normal | Move to left / lower / upper / right window |
| `<C-Up>` / `<C-Down>` | Normal | Increase / decrease window height |
| `<C-Left>` / `<C-Right>` | Normal | Decrease / increase window width |
| `<leader>wv` | Normal | Split window vertically |
| `<leader>ws` | Normal | Split window horizontally |
| `<leader>wd` | Normal | Close current window |
| `<leader>w=` | Normal | Equalize split sizes |
| `<S-h>` / `<S-l>` | Normal | Previous / next buffer |
| `<leader>bd` | Normal | Delete current buffer |
| `<leader>bo` | Normal | Delete all other buffers |
| `<C-d>` / `<C-u>` | Normal | Half-page down / up (keeps cursor centered) |
| `n` / `N` | Normal | Next / previous search match (keeps cursor centered) |
| `q` | Normal | Close auxiliary windows (`help`, `qf`, `checkhealth`, `man`, `lspinfo`, `notify`, `neotest`) |
| `<C-/>` | Normal, Terminal | Toggle floating terminal |
| `<Esc><Esc>` | Terminal | Exit terminal mode to Normal mode |
| `<leader>qq` | Normal | Quit all |

---

## Editing & Text Objects

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<` / `>` | Visual | Indent left / right while staying in Visual mode |
| `J` / `K` | Visual | Move selected lines down / up |
| `<leader>p` | Visual | Paste over selection without overwriting yank register |
| `gsa` | Normal, Visual | Add surrounding (`mini.surround`) |
| `gsd` | Normal | Delete surrounding |
| `gsr` | Normal | Replace surrounding |
| `gsf` / `gsF` | Normal | Find surrounding right / left |
| `gsh` | Normal | Highlight surrounding |
| `gsn` | Normal | Update surround search line count |
| `a...` / `i...` | Operator, Visual | Enhanced text objects (`mini.ai`: functions, calls, arguments, tags, brackets, quotes) |
| `]t` / `[t` | Normal | Next / previous `TODO` / `FIXME` / `HACK` / `NOTE` comment |

> **Auto-pairs & Tags:** Brackets/quotes auto-close (`nvim-autopairs`) and JSX/TSX/HTML/Razor tags auto-close and auto-rename (`nvim-ts-autotag`).

---

## Files, Explorer & Search (`snacks.nvim`)

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<leader>e` | Normal | Toggle file explorer (replaces netrw) |
| `<leader><space>` | Normal | Smart find files |
| `<leader>ff` | Normal | Find files (includes hidden files) |
| `<leader>fr` | Normal | Recent files |
| `<leader>fb` | Normal | Open buffers |
| `<leader>fg` | Normal | Git-tracked files |
| `<leader>/` or `<leader>sg` | Normal | Live grep across workspace |
| `<leader>sw` | Normal, Visual | Grep word under cursor or visual selection |
| `<leader>sb` | Normal | Fuzzy-search lines in current buffer |
| `<leader>sd` | Normal | Search workspace diagnostics |
| `<leader>sD` | Normal | Search buffer diagnostics |
| `<leader>st` | Normal | Search TODO comments |
| `<leader>sh` | Normal | Search Neovim help pages |
| `<leader>sk` | Normal | Fuzzy-search all keymaps |
| `<leader>sC` | Normal | Open this cheatsheet (`README.md`) |
| `<leader>sr` | Normal | Resume last picker |
| `<leader>su` | Normal | Browse undo history |

### Inside File Explorer (`<leader>e`)

- `a` — Add file or directory (end with `/` for directory)
- `r` — Rename file/directory
- `d` — Delete file/directory
- `<Tab>` — Select multiple items, then `m` to move or `c` to copy into the hovered directory
- `H` — Toggle hidden files
- `q` / `<Esc>` — Close explorer

---

## Completion (`blink.cmp`)

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<C-space>` | Insert | Show completion menu or toggle documentation |
| `<CR>` / `<C-y>` | Insert | Accept selected completion item |
| `<C-e>` | Insert | Hide completion menu |
| `<C-n>` / `<C-p>` | Insert | Select next / previous completion item |
| `<Tab>` / `<S-Tab>` | Insert | Jump forward / backward in snippet, or cycle items |
| `<C-b>` / `<C-f>` | Insert | Scroll completion documentation up / down |
| `<C-k>` | Insert | Show signature help |

---

## LSP, Diagnostics & Formatting

### General LSP (active on any attached buffer)

| Key | Mode | Description |
| :--- | :--- | :--- |
| `gd` | Normal | Goto definition |
| `gD` | Normal | Goto declaration |
| `gr` | Normal | Find references |
| `gi` | Normal | Goto implementation |
| `gy` | Normal | Goto type definition |
| `K` | Normal | Hover documentation |
| `gK` | Normal | Signature help |
| `]]` / `[[` | Normal | Jump to next / previous reference of word under cursor |
| `<leader>ca` | Normal, Visual | Code action |
| `<leader>cr` | Normal | Rename symbol |
| `<leader>cR` | Normal | Rename current file (updates imports when LSP supports it) |
| `<leader>cs` | Normal | Document symbols |
| `<leader>cS` | Normal | Workspace symbols |
| `<leader>cl` | Normal | Run code lens |
| `<leader>cL` | Normal | Refresh code lens |
| `<leader>cf` | Normal, Visual | Format buffer or selection (`conform.nvim`) |

### Diagnostics & Trouble

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<leader>cd` | Normal | Open line diagnostics float |
| `]d` / `[d` | Normal | Jump to next / previous diagnostic |
| `]e` / `[e` | Normal | Jump to next / previous error |
| `]q` / `[q` | Normal | Next / previous quickfix item |
| `<leader>xx` | Normal | Toggle workspace diagnostics (`Trouble`) |
| `<leader>xX` | Normal | Toggle buffer diagnostics (`Trouble`) |
| `<leader>xs` | Normal | Toggle document symbols (`Trouble`) |
| `<leader>xq` | Normal | Toggle quickfix list (`Trouble`) |

### UI Toggles

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<leader>uh` | Normal | Toggle LSP inlay hints |
| `<leader>uf` | Normal | Toggle format on save |
| `<leader>ub` | Normal | Toggle inline git blame |
| `<leader>uw` | Normal | Toggle word wrap |
| `<leader>un` | Normal | Show notification history |
| `<leader>uC` | Normal | Pick colorscheme |
| `<leader>?` | Normal | Show buffer-local keymaps (`which-key`) |

---

## C# / .NET (`easy-dotnet.nvim`)

- **LSP:** Built-in Microsoft Roslyn (`easy_dotnet`) with Roslynator analyzers, full-solution analysis, inlay hints, code lenses, Razor/CSHTML support, enhanced file-rename on symbol rename, and automatic restart on Git branch changes.
- **Formatter:** `csharpier` (auto-runs asynchronously after save; 4-space default indentation for `.cs`, `.razor`, `.xml`/`.csproj`/`.props`).
- **Debugger:** `netcoredbg` (`coreclr`).
- **Tests:** `neotest-vstest` (xUnit, NUnit, MSTest) + `easy-dotnet` test runner.

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<leader>nn` | Normal | Open `.NET` command menu (`:Dotnet`) |
| `<leader>nb` | Normal | Build project/solution (`:Dotnet build`) |
| `<leader>nr` | Normal | Run project (`:Dotnet run`) |
| `<leader>nt` | Normal | Open `.NET` test runner (`:Dotnet testrunner`) |
| `<leader>np` | Normal | Project & NuGet package view (`:Dotnet project view`) |
| `<leader>ns` | Normal | Manage user secrets (`:Dotnet secrets`) |
| `<leader>nR` | Normal | Restore packages (`:Dotnet restore`) |
| `<leader>nc` | Normal | Clean solution/project (`:Dotnet clean`) |
| `<leader>nu` | Normal | Remove unnecessary usings (`:Dotnet lsp fixusings`) |
| `<leader>nT` | Normal | Select active `.sln` solution (`:Dotnet solution select`) |
| `<leader>nL` | Normal | Restart Roslyn LSP (`:lsp restart easy_dotnet`) |

---

## TypeScript / JavaScript / Web (`vtsls` + `eslint`)

- **LSPs:** `vtsls` (auto-detects workspace `tsdk`, auto-updates imports on file move, inlay hints), `eslint`, `tailwindcss`, `jsonls` (with `SchemaStore.nvim`), `html`, `cssls`.
- **Formatters:** Uses `biome` automatically if `biome.json`/`biome.jsonc` is detected; otherwise falls back to `prettierd` → `prettier`.
- **Debugger:** `js-debug-adapter` (`pwa-node` & `pwa-chrome`).
- **Tests:** `neotest-vitest` and `neotest-jest`.

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<leader>co` | Normal | Organize imports |
| `<leader>cM` | Normal | Add all missing imports |
| `<leader>cu` | Normal | Remove unused imports |
| `<leader>cD` | Normal | Fix all TypeScript diagnostics |
| `<leader>cV` | Normal | Select workspace vs bundled TypeScript version |
| `<leader>ce` | Normal | Run ESLint fix all (`:LspEslintFixAll`) |

---

## Debugging (`nvim-dap` + `nvim-dap-ui`)

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<F5>` or `<leader>dc` | Normal | Start debugging / continue |
| `<F10>` or `<leader>do` | Normal | Step over |
| `<F11>` or `<leader>di` | Normal | Step into |
| `<F12>` or `<leader>dO` | Normal | Step out |
| `<leader>db` | Normal | Toggle breakpoint |
| `<leader>dB` | Normal | Set conditional breakpoint |
| `<leader>dr` | Normal | Toggle DAP REPL |
| `<leader>dl` | Normal | Re-run last debug configuration |
| `<leader>dt` | Normal | Terminate debug session |
| `<leader>du` | Normal | Toggle DAP UI |
| `<leader>de` | Normal, Visual | Evaluate expression under cursor / selection |

---

## Testing (`neotest`)

Supports C# (`neotest-vstest`), Vitest (`neotest-vitest`), and Jest (`neotest-jest`).

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<leader>tt` | Normal | Run nearest test |
| `<leader>tf` | Normal | Run all tests in current file |
| `<leader>ta` | Normal | Run all tests in workspace |
| `<leader>td` | Normal | Debug nearest test (via `nvim-dap`) |
| `<leader>ts` | Normal | Toggle test summary tree |
| `<leader>to` | Normal | Show test output popup |
| `<leader>tO` | Normal | Toggle test output panel |
| `<leader>tS` | Normal | Stop running tests |

---

## AI — Antigravity or Cursor (`sidekick.nvim`)

Runs your selected AI CLI (**Antigravity `agy`** or **Cursor `cursor-agent`/`agent`**) in a persistent right-hand split, passes Neovim buffer/selection/diagnostic context, and automatically reloads buffers when the AI edits files.

**Choosing your tool per machine (without modifying Git files):**
1. Press **`<leader>as`** (or run `:AISelect`) to pick **Antigravity** or **Cursor** — your choice is saved locally in Neovim's state directory (`stdpath("state")/ai_tool.txt`) per machine.
2. Or set the environment variable `NVIM_AI_TOOL=cursor` (e.g. at work) / `NVIM_AI_TOOL=antigravity` (at home).
3. If neither is set, it auto-detects whichever CLI (`agy` or `cursor-agent`/`agent`) is installed on `PATH`.

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<leader>aa` or `<C-.>` | Normal (and Terminal/Insert/Visual for `<C-.>`) | Toggle active AI sidebar |
| `<leader>as` | Normal | Select active AI tool (**Antigravity** or **Cursor**, persisted per machine) |
| `<leader>at` | Normal, Visual | Send cursor position or visual selection (`{this}`) |
| `<leader>af` | Normal | Send current file (`{file}`) |
| `<leader>av` | Visual | Send visual selection (`{selection}`) |
| `<leader>ap` | Normal, Visual | Pick a prompt (`explain`, `fix`, `diagnostics`, `tests`, `review`, `optimize`, `document`, `changes`) |
| `<leader>ad` | Normal | Close active AI CLI session |

### Inside the AI Terminal

- `<C-h>` — Jump back to your code window on the left
- `<C-z>` — Return to previous window without hiding the AI sidebar
- `<C-q>` — Enter Normal mode (press `q` or `<C-q>` again to hide)
- `<C-.>` — Toggle/hide the AI sidebar
- `<C-p>` — Insert a prompt or context snippet directly
- `<C-f>` / `<C-b>` — Open file / buffer picker to reference in chat

---

## Docker

- **LSPs:** `dockerls` (`Dockerfile` / `Containerfile`), `docker_compose_language_service` (`docker-compose*.yml` / `compose*.yaml`), and `yamlls` (with `SchemaStore.nvim` for other YAML files).
- **Linter:** `hadolint` (runs automatically on `Dockerfile` via `nvim-lint` once installed with `:MasonToolsInstall`).
- **Treesitter & Formatting:** `dockerfile` and `yaml` Treesitter highlighting/folding/indentation; Compose YAML files format with `prettierd` → `prettier`.

| Key | Mode | Description |
| :--- | :--- | :--- |
| `<leader>D` | Normal | Toggle LazyDocker in a floating terminal (if `lazydocker` is installed) |

---

## Git (`gitsigns.nvim` + `snacks.nvim`)

> **Inline Git Blame:** Enabled by default — pausing on any line shows `<author>, <relative time> · <summary>` as virtual text at the end of the line (toggle with `<leader>ub`).

| Key | Mode | Description |
| :--- | :--- | :--- |
| `]h` / `[h` | Normal | Next / previous git hunk |
| `<leader>ghs` | Normal, Visual | Stage hunk |
| `<leader>ghr` | Normal, Visual | Reset hunk |
| `<leader>ghS` | Normal | Stage entire buffer |
| `<leader>ghu` | Normal | Undo last staged hunk |
| `<leader>ghp` | Normal | Preview hunk inline |
| `<leader>ghb` | Normal | Show full git blame popup for current line |
| `<leader>ghd` | Normal | Diff current file |
| `<leader>gb` | Normal | Toggle full-file git blame sidebar (`<CR>` to inspect commit, `q` to close) |
| `<leader>ub` | Normal | Toggle inline current-line git blame |
| `<leader>gg` | Normal | Open Lazygit (if `lazygit` is installed) |
| `<leader>gs` | Normal | Git status picker |
| `<leader>gl` | Normal | Git log picker |
| `<leader>gB` | Normal, Visual | Open file/selection in browser |

---

## Maintenance & Ex Commands

| Command | Description |
| :--- | :--- |
| `:Cheatsheet` | Open this `README.md` guide in a split |
| `:Lazy` | Manage and update Neovim plugins |
| `:Mason` | Open Mason UI for LSPs, formatters, and debuggers |
| `:MasonToolsInstall` / `:MasonToolsUpdate` | Install or update all configured Mason tools |
| `:TSInstallDefaults` | Install all configured C#, TypeScript, and web Treesitter parsers |
| `:TSUpdate` | Update installed Treesitter parsers |
| `:ConformInfo` | Show configured and active formatters for the current buffer |
| `:lsp restart [name]` / `:lsp log` | Restart LSP servers (e.g. `:lsp restart easy_dotnet`) or open LSP logs |
| `:checkhealth vim.lsp` | Inspect attached LSP servers and health |
| `:Dotnet` / `:Dotnet _server update` | Open `easy-dotnet` menu or update the `EasyDotnet` server tool |
| `:checkhealth` | Run full Neovim and plugin health checks |
