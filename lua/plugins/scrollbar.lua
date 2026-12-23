return {
  --es un abarra de desplazamiento (scrollbar) a la derecha como en vscode
  "petertriho/nvim-scrollbar",
  event = "BufReadPost",
  config = function()
    -- Paleta GitHub Dark
    local gh = {
      handle = "#21262d",
      orange = "#f78166",
      error = "#f85149",
      warn = "#d29922",
      info = "#539bf5",
      hint = "#a371f7",
      purple = "#bc8cff",
    }
    require("scrollbar").setup({
      marks = {
        Search = { highlight = { fg = gh.orange } },
        Error = { highlight = { fg = gh.error } },
        Warn = { highlight = { fg = gh.warn } },
        Info = { highlight = { fg = gh.info } },
        Hint = { highlight = { fg = gh.hint } },
        Misc = { highlight = { fg = gh.purple } },
      },
      providers = {
        search = true,
        diagnostic = true,
        gitsigns = true,
      },
      scrollbar = {
        thumb = {
          highlight = { bg = gh.handle },
        },
      },
    })
  end,
}
