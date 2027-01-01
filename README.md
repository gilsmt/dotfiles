# dotfiles

Personal configuration for macOS (Apple Silicon): shell, Git/SSH, editor, AI tooling, and everything installable via Homebrew.

## Layout

Repo paths mirror where they install — copy or symlink to taste:

| Path                                                   | Installs to                                                                                    |
| ------------------------------------------------------ | ---------------------------------------------------------------------------------------------- |
| `zshrc`, `zprofile`                                    | `~/.zshrc`, `~/.zprofile` (Zed as `$EDITOR`, lazy-loaded nvm, Bun, `~/.local/bin` on PATH)     |
| `Brewfile`                                             | taps, formulae, casks, editor extensions, `uv` tools, and global `npm` packages (`brew bundle`) |
| `git/gitconfig`                                        | `~/.gitconfig` (includes per-machine `~/.gitconfig.local` — see `git/gitconfig.local.example`) |
| `ssh/config`                                           | `~/.ssh/config`                                                                                    |
| `.config/gh/config.yml`                                | `~/.config/gh/config.yml` (only the `co` alias; everything else is gh defaults)                    |
| `.config/starship.toml`                                | `~/.config/starship.toml` (lean prompt: path, git, Node/Bun/Python, ❯)                            |
| `.config/zed/`                                         | `~/.config/zed/` (settings, keymap, tasks)                                                     |
| `.vscode/`                                             | Cursor/VS Code user settings (settings, keybindings)                                           |
| `mcp.json`                                             | ADE MCP server configs                                                                         |
| `bin/git-line-history`                                 | `~/.local/bin/` (Zed task showing line history)                                                |
| `.npmrc`, `.editorconfig`, `.stylua.toml`, `ruff.toml` | `~/`                                                                                           |
