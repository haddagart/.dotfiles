return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  config = function()
    -- Detect flavour based on current system theme setting
    local flavour = vim.o.background == "light" and "latte" or "mocha"
    -- Load the colorscheme with the detected flavour
    require("catppuccin").setup({ flavour = flavour })
    vim.cmd("colorscheme catppuccin")
  end,
}
