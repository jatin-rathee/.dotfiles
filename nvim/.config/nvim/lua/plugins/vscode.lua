return {
  -- same theme as VS Code; transparent so Ghostty's blur shows through
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = { flavour = "mocha", transparent_background = true },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "catppuccin" } },

  -- explorer on the right, like workbench.sideBar.location = "right"
  {
    "folke/snacks.nvim",
    opts = { picker = { sources = { explorer = { layout = { layout = { position = "right" } } } } } },
  },

  -- Cmd+D: add next occurrence as a cursor
  {
    "mg979/vim-visual-multi",
    init = function()
      vim.g.VM_maps = { ["Find Under"] = "<M-d>", ["Find Subword Under"] = "<M-d>" }
    end,
  },
}
