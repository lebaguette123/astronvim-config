return {
  -- Roslyn language server integration
  {
    "seblyng/roslyn.nvim",
    opts = {
      -- Default configuration for now.
    },
  },

  -- .NET development workflow
  {
    "GustavEikaas/easy-dotnet.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "folke/snacks.nvim",
      "mfussenegger/nvim-dap",
    },
    config = function()
      require("easy-dotnet").setup {
        -- roslyn.nvim owns the language server.
        lsp = {
          enabled = false,
        },
      }
    end,
  },

  -- C# Treesitter parser
  {
    "AstroNvim/astrocore",
    optional = true,
    opts = function(_, opts)
      opts.treesitter = opts.treesitter or {}

      if opts.treesitter.ensure_installed ~= "all" then
        opts.treesitter.ensure_installed = opts.treesitter.ensure_installed or {}

        require("astrocore").list_insert_unique(opts.treesitter.ensure_installed, { "c_sharp" })
      end
    end,
  },

  -- C# formatting
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}

      opts.formatters_by_ft.cs = { "csharpier" }
    end,
  },
}
