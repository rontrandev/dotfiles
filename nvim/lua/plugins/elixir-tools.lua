return {
  {
    "elixir-tools/elixir-tools.nvim",
    ft = { "elixir", "eelixir", "heex", "surface" },
    main = "elixir",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      elixirls = { enable = false },
      nextls = { enable = false },
      credo = { enable = false },
    },
  },
}
