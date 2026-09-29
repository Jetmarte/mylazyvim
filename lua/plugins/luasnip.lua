return {
  -- manejador de snipets
  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    build = "make install_jsregexp",
    config = function()
      local ls = require("luasnip")

      -- Neovim asigna a .tsx el filetype `typescriptreact` y a .jsx el filetype
      -- `javascriptreact`, por lo que los snippets del archivo `tsx.lua`
      -- (registrados para `tsx`) nunca se cargan en proyectos React/Next.
      ls.filetype_extend("typescriptreact", { "tsx" })
      ls.filetype_extend("javascriptreact", { "tsx" })
      ls.filetype_extend("typescript", { "tsx" })
      ls.filetype_extend("javascript", { "tsx" })

      require("luasnip.loaders.from_lua").lazy_load({
        paths = { vim.fn.stdpath("config") .. "/lua/snippets" },
      })
    end,
  },
}
