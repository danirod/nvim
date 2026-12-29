(import-macros {: uses-pack! : wk-spec!} :deezmacros)

(uses-pack! {:src "https://github.com/junegunn/fzf"
             :version (vim.version.range "^0.77.0")}
            "https://github.com/ibhagwan/fzf-lua")

(let [fzf (require :fzf-lua)
      wk (require :which-key)]
  (fzf.setup {1 :fzf-native})
  (wk.add [(wk-spec! "<Leader>," fzf.files {:desc "List files"})
           (wk-spec! :<Leader>. fzf.buffers {:desc "List buffers"})
           (wk-spec! :<C-T> fzf.grep {:desc "Start grep"})]))
