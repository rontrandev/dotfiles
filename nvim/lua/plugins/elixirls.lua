return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        dexter = {
          on_attach = function(client)
            -- Let ElixirLS provide completion while Dexter handles navigation.
            client.server_capabilities.completionProvider = false
          end,
        },
        elixirls = {
          on_attach = function(client)
            client.server_capabilities.definitionProvider = false
            client.server_capabilities.hoverProvider = false
            client.server_capabilities.referencesProvider = false
          end,
        },
      },
    },
  },
}
