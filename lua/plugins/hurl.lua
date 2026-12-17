return {
  "jellydn/hurl.nvim",
  dependencies = {
    "MunifTanjim/nui.nvim",
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  ft = "hurl",
  opts = {
    -- Show debugging info
    debug = false,
    -- Show notification on run
    show_notification = false,
    -- Show response in popup or split
    mode = "split",
    -- Default formatter
    formatters = {
      json = { "jq" }, -- Make sure you have install jq in your system, e.g: brew install jq
      html = {
        "prettier", -- Make sure you have install prettier in your system, e.g: npm install -g prettier
        "--parser",
        "html",
      },
    },
  },
  keys = {
    -- Run API request
    { "<leader>hA", "<cmd>HurlRunner<CR>", desc = "Run All requests", ft = "hurl" },
    { "<leader>ha", "<cmd>HurlRunnerAt<CR>", desc = "Run Api request", ft = "hurl" },
    { "<leader>he", "<cmd>HurlRunnerToEntry<CR>", desc = "Run Api request to entry", ft = "hurl" },
    { "<leader>hm", "<cmd>HurlToggleMode<CR>", desc = "Hurl Toggle Mode", ft = "hurl" },
    { "<leader>hv", "<cmd>HurlVerbose<CR>", desc = "Run Api in verbose mode", ft = "hurl" },
    -- Run Hurl request in visual mode
    -- { "<leader>h", ":HurlRunner<CR>", desc = "Hurl Runner", mode = "v", ft = "hurl" },
  },
}
