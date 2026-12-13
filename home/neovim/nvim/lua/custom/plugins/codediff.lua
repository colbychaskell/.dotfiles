-- Side-by-side diff view with a file explorer, for reviewing agent changes
return {
  "esmuellert/codediff.nvim",
  cmd = "CodeDiff",
  opts = {
    explorer = {
      width = 50,
      auto_open_on_cursor = true,
      view_mode = "tree", -- "list" or "tree"
      line_stats = {
        enabled = true,
      },
    },
    diff = {
      compact = true,
      compact_context_lines = 8,
      compact_sync_folds = true, -- open/close folds in both panes together
    },
  },
  keys = {
    { "<leader>dv", "<cmd>CodeDiff<cr>", desc = "[D]iff [v]iew toggle" },
    { "<leader>dh", "<cmd>CodeDiff history %<cr>", desc = "[D]iff [h]istory of current file" },
    { "<leader>dH", "<cmd>CodeDiff history<cr>", desc = "[D]iff [H]istory of repo" },
  },
}
