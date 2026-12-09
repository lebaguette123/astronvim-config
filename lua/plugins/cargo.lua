---@type LazySpec
return {
  {
    "nwiizo/cargo.nvim",
    build = "cargo build --locked --release",
    ft = { "rust", "toml" },
    cmd = {
      "CargoBench",
      "CargoBuild",
      "CargoClean",
      "CargoDoc",
      "CargoNew",
      "CargoRun",
      "CargoRunTerm",
      "CargoTest",
      "CargoUpdate",
      "CargoCheck",
      "CargoClippy",
      "CargoAdd",
      "CargoRemove",
      "CargoFmt",
      "CargoFix",
    },
    opts = {
      window_width = 0.8,
      window_height = 0.8,
      border = "rounded",
      auto_close = true,
      close_timeout = 5000,
    },
    config = function(_, opts) require("cargo").setup(opts) end,
    dependencies = {
      "AstroNvim/astrocore",
      opts = function(_, core_opts)
        local maps = core_opts.mappings
        -- Create a <Leader>C group for Cargo CLI commands (avoids conflicting with <Leader>c close buffer)
        maps.n["<Leader>C"] = { desc = "Cargo" }
        maps.n["<Leader>Cb"] = { "<cmd>CargoBuild<cr>", desc = "Cargo Build" }
        maps.n["<Leader>Cc"] = { "<cmd>CargoCheck<cr>", desc = "Cargo Check" }
        maps.n["<Leader>Cl"] = { "<cmd>CargoClippy<cr>", desc = "Cargo Clippy" }
        maps.n["<Leader>Cr"] = { "<cmd>CargoRunTerm<cr>", desc = "Cargo Run (Interactive)" }
        maps.n["<Leader>Ct"] = { "<cmd>CargoTest<cr>", desc = "Cargo Test" }
        maps.n["<Leader>Ca"] = { "<cmd>CargoAdd<cr>", desc = "Cargo Add Crate" }
        maps.n["<Leader>Cu"] = { "<cmd>CargoUpdate<cr>", desc = "Cargo Update" }
      end,
    },
  },
}
