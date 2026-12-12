-- Everforest: neanias/everforest-nvim, the plugin Omarchy 4.5's everforest
-- theme ships instead of its generic aether template (themes/everforest/
-- neovim.lua). "medium" is the background that matches the terminal's #2d353b
-- (canonical palette: shared/ghostty/themes/everforest), so nvim sits flush
-- with it. One theme regardless of macOS appearance, so no auto-dark-mode.
return {
  {
    "neanias/everforest-nvim",
    name = "everforest",
    lazy = false,
    priority = 1000,
    opts = {
      background = "medium",
    },
    config = function(_, opts)
      require("everforest").setup(opts)
      vim.o.background = "dark"
      vim.cmd.colorscheme("everforest")
    end,
  },
}
