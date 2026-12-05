local platform = require("traap.core.platform")

return {
  "nvim-mini/mini.icons",
  enabled = platform.is_nvim(),
  init = function()
    -- Plugins that still require nvim-web-devicons get mini.icons.
    -- package.loaded is set first so a require during setup cannot reenter.
    package.preload["nvim-web-devicons"] = function()
      package.loaded["nvim-web-devicons"] = {}
      require("mini.icons").setup()
      require("mini.icons").mock_nvim_web_devicons()
      return package.loaded["nvim-web-devicons"]
    end
  end,
  config = function(_, opts)
    require("mini.icons").setup(opts)
    require("mini.icons").mock_nvim_web_devicons()
  end,
}
