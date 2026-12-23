-- Override del extra lazyvim.plugins.extras.ai.copilot:
-- - evitar que `:Copilot auth` se ejecute automáticamente al instalar
-- - usar ghost text inline con los mismos atajos que se tenían con neocodeium
return {
  {
    "zbirenbaum/copilot.lua",
    build = false,
    opts = {
      suggestion = {
        enabled = true,
        auto_trigger = true,
        hide_during_completion = false,
        keymap = {
          accept = "<A-m>",
          accept_line = "<A-l>",
          accept_word = "<A-w>",
          next = "<A-n>",
          prev = "<A-b>",
          dismiss = "<A-k>",
        },
      },
    },
  },
}
