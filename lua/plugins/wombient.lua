return {
  "wom/wombient",
  keys = {
    {
      "<leader>uw",
      function()
        require("wombient").toggle()
      end,
      desc = "Toggle Wombient",
    },
  },
  config = function()
    require("wombient").setup({
      palette = {
        base_blend = 0.20, -- default 0.10: color base del bloque 1
        step = 0.03, -- default 0.015: incremento de contraste por nivel
      },
    })
  end,
}
