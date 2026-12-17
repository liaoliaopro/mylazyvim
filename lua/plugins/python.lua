return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- Disable inlay hints by default for Python (still toggleable with <leader>uh)
      opts.inlay_hints = opts.inlay_hints or {}
      opts.inlay_hints.exclude = opts.inlay_hints.exclude or {}
      if not vim.tbl_contains(opts.inlay_hints.exclude, "python") then
        table.insert(opts.inlay_hints.exclude, "python")
      end

      opts.servers = opts.servers or {}
      opts.servers.basedpyright = vim.tbl_deep_extend("force", opts.servers.basedpyright or {}, {
        settings = {
          basedpyright = {
            -- Let ruff handle import sorting
            disableOrganizeImports = true,
            analysis = {
              -- basedpyright defaults to "recommended" (stricter than "strict"),
              -- which spams missing-stub & Unknown-type warnings on pandas/sklearn/etc.
              -- Project-level pyproject.toml / pyrightconfig.json still takes precedence.
              typeCheckingMode = "standard",
              inlayHints = {
                -- Used when inlay hints are toggled on via <leader>uh
                variableTypes = true,
                functionReturnTypes = true,
                callArgumentNames = false,
                genericTypes = false,
              },
            },
          },
        },
      })
    end,
  },
}
