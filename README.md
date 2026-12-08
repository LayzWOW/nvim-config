For a Neovim config README.md, keep it scannable so you (or anyone else) can set it up on a new machine quickly:

1. Overview — Brief 1–2 line summary (e.g., plugin manager used like lazy.nvim, target Neovim version).
2. Prerequisites — Required system tools (e.g., neovim >= 0.10, git, ripgrep, fd, nodejs, a Nerd Font, C compiler for Treesitter).
3. Installation — Exact commands to back up any existing config and clone/symlink yours into ~/.config/nvim.
4. Structure — Quick tree of init.lua and lua/ (e.g., plugins/, config/keymaps.lua, config/options.lua).
5. Key Plugins — Short list of your main plugins (LSP, completion, fuzzy finder, Treesitter, git, etc.).
6. Custom Keymaps — Your leader key and the non-default shortcuts you actually want to remember.
7. Post-Install — First-launch steps (e.g., :Lazy sync, :Mason, :checkhealth).
