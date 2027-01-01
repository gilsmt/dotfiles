# dotfiles

Personal configuration for macOS (Apple Silicon): shell, Git/SSH, editor, AI tooling, and everything installable via Homebrew.

## Layout

Repo paths mirror where they install — copy or symlink to taste:

| Path                                   | Installs to                                                                                     |
| -------------------------------------- | ----------------------------------------------------------------------------------------------- |
| `zshrc`, `zprofile`                    | `~/.zshrc`, `~/.zprofile` (Zed as `$EDITOR`, lazy-loaded nvm, Bun, `~/.local/bin` on PATH)      |
| `Brewfile`                             | taps, formulae, casks, editor extensions, `uv` tools, and global `npm` packages (`brew bundle`) |
| `git/gitconfig`                        | `~/.gitconfig` (includes per-machine `~/.gitconfig.local` — see `git/gitconfig.local.example`)  |
| `.config/gh/config.yml`                | `~/.config/gh/config.yml` (only the `co` alias; everything else is gh defaults)                 |
| `.config/starship.toml`                | `~/.config/starship.toml` (lean prompt: path, git, Node/Bun/Python, ❯)                          |
| `.config/zed/`                         | `~/.config/zed/` (settings, keymap, tasks)                                                      |
| `.vscode/`                             | Cursor user settings — copy to `~/Library/Application Support/Cursor/User/` (not `~/.vscode/`)  |
| `.cursor/mcp.json`                     | `~/.cursor/mcp.json` (sanitized template: the live file holds API keys — merge, don't symlink)  |
| `.agents/skills`                       | symlink to sibling skills repo (`../skills/.agents/skills`; requires that checkout)             |
| `bin/git-line-history`                 | `~/.local/bin/` (Zed task showing line history)                                                 |
| `.editorconfig`, `ruff.toml`, `.npmrc` | `~/`                                                                                            |
