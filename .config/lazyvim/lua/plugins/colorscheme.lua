return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = { style = "night" },
  },
  {
    "navarasu/onedark.nvim",
    priority = 1000, -- Asegura que cargue antes que otros plugins
    opts = {
      style = "deep", -- Opciones: 'dark', 'darker', 'cool', 'deep', 'warm', 'warmer', 'light'
    },
  },

  -- Configure LazyVim to load gruvbox
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "onedark",
    },
  },
}
