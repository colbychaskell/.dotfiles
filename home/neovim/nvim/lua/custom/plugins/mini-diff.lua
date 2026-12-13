-- Inline diff overlay. Uses craftzdog's fork, whose "hunk" overlay style shows
-- the old lines as one block above the new ones, as in `git diff`.
return {
  "craftzdog/mini.diff",
  branch = "feat/grouping",
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    view = {
      overlay_style = "hunk",
    },
    mappings = {
      -- gitsigns already maps ]c and [c
      goto_first = "",
      goto_prev = "",
      goto_next = "",
      goto_last = "",
    },
  },
  config = function(plugin, opts)
    -- mini.nvim also ships lua/mini/diff.lua and wins the require, so load the fork directly
    package.loaded["mini.diff"] = dofile(plugin.dir .. "/lua/mini/diff.lua")
    require("mini.diff").setup(opts)
  end,
  keys = {
    {
      "<leader>go",
      function()
        require("mini.diff").toggle_overlay()
      end,
      desc = "[G]it diff [o]verlay toggle",
    },
  },
}
