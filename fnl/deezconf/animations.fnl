(import-macros {: uses-pack!} :deezmacros)

(uses-pack! {:src "https://github.com/sphamba/smear-cursor.nvim"
             :version (vim.version.range "^0.6.2")})

(let [smear-cursor (require :smear_cursor)]
  (smear-cursor.setup))
