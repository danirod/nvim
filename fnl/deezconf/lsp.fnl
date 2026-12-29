;; LSP and completion. I might merge this and format.fnl into coding.fnl

(import-macros {: uses-pack!} :deezmacros)

(uses-pack! {:src "https://github.com/williamboman/mason.nvim"
             :version (vim.version.range "^2.3.1")}
            {:src "https://github.com/williamboman/mason-lspconfig.nvim"
             :version (vim.version.range "^2.3.0")}
            {:src "https://github.com/saghen/blink.cmp"
             :version (vim.version.range "^1.10.2")}
            {:src "https://github.com/j-hui/fidget.nvim"
             :version (vim.version.range "^2.0.0")}
            {:src "https://github.com/neovim/nvim-lspconfig"
             :version (vim.version.range "^2.14.0")}
            "https://github.com/dgagn/diagflow.nvim")

;; TODO: Since both format.fnl and lsp.fnl this also should be part of coding.fnl.
;; (Maybe LSPs have to be installed outside of Neovim since Opencode could use them too.)
(let [mason (require :mason)]
  (mason.setup))

;; LSP server configurations
(let [stdpath (vim.fn.stdpath "data")
      astro-tsdk (.. stdpath "/mason/packages/astro-language-server/node_modules/typescript/lib")]
  (vim.lsp.config :astro {:init_options {:typescript {:tsdk astro-tsdk}}}))
(vim.lsp.config :intelephense {:cmd [:env :HOME=/tmp :intelephense :--stdio]})
(vim.lsp.config :lua_ls
                {:settings {:Lua {:completion {:callSnippet :Replace}
                                  :runtime {:version :LuaJIT}
                                  :workspace {:library (vim.api.nvim_get_runtime_file ""
                                                                                      true)}
                                  :telemetry {:enable false}
                                  :diagnostics {:globals [:vim]}}}})
(vim.lsp.enable :astro)
(vim.lsp.enable :blueprint_ls)
(vim.lsp.enable :emmet_language_server)
(vim.lsp.enable :fennel_language_server)
(vim.lsp.enable :clangd)
(vim.lsp.enable :rubocop)
(vim.lsp.enable :ruby_lsp)
(vim.lsp.enable :rust_analyzer)
(vim.lsp.enable :ts_ls)
(vim.lsp.enable :vala_ls)

;; TODO: configure keybindings. K for the hover docs.
(let [diagflow (require :diagflow)]
  (diagflow.setup {:enable true :placement :inline}))

(fn lsp-attach-callback [args]
  (let [client-id args.data.client_id
        client (vim.lsp.get_client_by_id client-id)
        buffer args.buf]
    (when (and client (client:supports_method :textDocument/inlayHint))
      (vim.lsp.inlay_hint.enable true {:bufnr buffer}))))

(let [group (vim.api.nvim_create_augroup :user_lsp {:clear true})]
  (vim.api.nvim_create_autocmd :LspAttach
                               {: group :callback lsp-attach-callback}))

(let [blink (require :blink.cmp)]
  (blink.setup {:keymap {:preset :default
                        :<C-L> [:snippet_forward :fallback]
                        :<C-J> [:snippet_backward :fallback]}
                :fuzzy {:implementation :lua}
                :sources {:per_filetype {:gitcommit [:snippets]}}
                :completion {:menu {:border :single}
                             :documentation {:auto_show true :window {:border :single}}}}))

;; LSP status notifications
(let [fidget (require :fidget)]
  (fidget.setup {:logger {:level vim.log.levels.OFF :max_size false}
                 :notification {:window {:winblend 0 :border :none}}}))

; Note: I am intentionally NOT disabling semantic formatting because maybe the thing has gone better
; in the last two years. I am still vigilant and this comment is mostly a recall for me to port
; that part of the snippet if it starts doing bad things.
