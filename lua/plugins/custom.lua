return {
  -- 1️⃣ Venv selector plugin (Python virtualenv management)
  {
    "linux-cultist/venv-selector.nvim",
    cmd = "VenvSelect", -- lazy-load on command
    ft = "python", -- lazy-load for Python files
    keys = {
      { "<leader>cv", "<cmd>:VenvSelect<cr>", desc = "Select VirtualEnv", ft = "python" },
    },
    opts = {
      options = {
        notify_user_on_venv_activation = true,
      },
    },
  },
  ---
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "ninja", "rst" }, -- add your languages
    },
  },
  ---

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ruff = {
          cmd_env = { RUFF_TRACE = "messages" },
          init_options = {
            settings = {
              logLevel = "error",
            },
          },
        },
        ruff_lsp = {},
      },
      setup = {
        ["ruff"] = function()
          LazyVim.lsp.on_attach(function(client, _)
            -- Disable hover in favor of Pyright
            client.server_capabilities.hoverProvider = false
          end, "ruff")
        end,
        ["ruff_lsp"] = function()
          -- you can add per-server setup here if needed
        end,
      },
    },
    keys = {
      {
        "<leader>co",
        function()
          LazyVim.lsp.action["source.organizeImports"]()
        end,
        desc = "Organize Imports",
      },
    },
  },
}
