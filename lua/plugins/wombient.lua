return {
  "wom/wombient",
  keys = {
    { "<leader>uw", function() require("wombient").toggle() end, desc = "Toggle Wombient" },
  },
  config = function()
    require("wombient").setup()
  end,
}
