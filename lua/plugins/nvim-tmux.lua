return {
  {
    "aserowy/tmux.nvim",
    keys = {
      {
        "<C-h>",
        function()
          require("tmux").move_left()
        end,
        desc = "Move to left tmux/nvim pane",
      },
      {
        "<C-j>",
        function()
          require("tmux").move_bottom()
        end,
        desc = "Move to lower tmux/nvim pane",
      },
      {
        "<C-k>",
        function()
          require("tmux").move_top()
        end,
        desc = "Move to upper tmux/nvim pane",
      },
      {
        "<C-l>",
        function()
          require("tmux").move_right()
        end,
        desc = "Move to right tmux/nvim pane",
      },
      {
        "<M-h>",
        function()
          require("tmux").resize_left()
        end,
        desc = "Resize pane left",
      },
      {
        "<M-j>",
        function()
          require("tmux").resize_bottom()
        end,
        desc = "Resize pane down",
      },
      {
        "<M-k>",
        function()
          require("tmux").resize_top()
        end,
        desc = "Resize pane up",
      },
      {
        "<M-l>",
        function()
          require("tmux").resize_right()
        end,
        desc = "Resize pane right",
      },
    },
    opts = {},
  },
}
