# Instructions for agents

## Neovim is always updated

Always assume we are using the latest version of Neovim. Use the native help
system to confirm capabilities, new features and deprecations. There might be
new features or changes that are not on your dataset.

## Fennel

This config is written in fennel.

Hotpot (hotpot.nvim) is used to translate back to lua, which is what the
bootstrap sequence in @init.lua does. The actual entrypoint of this config is
@fnl/deezconf.fnl.

deezconf.fnl organization:
- No actual config instructions in this file, only `require` calls.
- `require` calls are organized in paragraphs based on their dependencies.
- `require` calls within a paragraph are organized alphabetically.

Useful macros live at @deezmacros.fnlm. Main purpose: language ergonomics.
Like, macros that reduce boilerplate and make more concise the actual config
files.

Actual configurations live in @fnl/deezconf/. For the main Neovim settings, use
@fnl/deezconf/opts.fnl. Rest of the files are organized by concern or by the
kind of plugin that is being configured.

Structure of a fnl file. Every section is optional, include it if needed, in
this order:

1. Calls to `import-macros`.
2. Invoke `uses-pack!` macro to define the pack dependencies of that file.
   Include transitive dependencies, in the order that is needed to allow the
   macro call to be successful.
3. Actual sections with purpose.

## Style guide for writing Lisp

According to Dani, at least.

### Use let bindings over global variables

So for instance we don't `local` things. Rather than `(local foo (require
:foo))`, we do `(let [foo (require :foo)])` and then we put the code that
depends in the binding.

(There is no justification for this, I have always written Lisp code this way
and I think is beautiful. The machine must preserve my poetry.)

Note: this doesn't apply to the `fn` primitive unless clearly it is a private
function defined ad-hoc for another let binding block. If the function is going
to be private, put it insde the let block or use a `lambda` as part of the let
binding.

## Additional rules

- Favour using the local packages rather than using the GitHub API or fetching websites directly.
  Most of the packages are locally available as Git repos, so you can inspect the Git history.
  You don't need to bother the web servers.
- Always use vim.pack, the native package manager for Neovim 0.12 and greater.
- Vim frameworks like LazyVim or SpaceVim are banned, never propose it.
