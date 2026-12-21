# Dotfiles

Personal config for macOS (Apple Silicon), synced from the source machine
on 2026-12-21. Git identity: personal `gilsmt`.

## Transfer to a new machine

Expected layout — `dotfiles` and the separate `skills` repo are siblings
(this is what `.agents/skills` and `opencode.json` assume):

```
~/Documents/proyectos/
├── dotfiles/   <- this repo
└── skills/     <- skills/.agents/skills
```

1. Install Xcode Command Line Tools and Homebrew, clone this repo
   (and `skills`), then install packages and editor extensions:

   ```sh
   brew bundle install --no-vscode --file=Brewfile
   python3 -c "import json; [print(e) for e in json.load(open('extensions.json'))['recommendations']]" \
     | while read -r ext; do cursor --install-extension "$ext"; done
   ```

   (`--no-vscode` because extensions are installed via Cursor; there is
   no `code` CLI on the source machine either.)

2. Copy configs per the file map below (adjust targets to taste):

   ```sh
   mkdir -p ~/.config/zed ~/.ssh ~/.local/bin ~/.config/opencode ~/.cursor ~/.agents \
     "$HOME/Library/Application Support/Cursor/User"
   cp zshrc ~/.zshrc; cp zprofile ~/.zprofile; cp .zshenv ~/.zshenv
   cp git/gitconfig ~/.gitconfig
   cp ssh/config ~/.ssh/config && chmod 700 ~/.ssh && chmod 600 ~/.ssh/config
   cp .npmrc .editorconfig ~/
   cp .config/zed/*.json ~/.config/zed/
   cp bin/git-line-history ~/.local/bin/
   cp .vscode/settings.json .vscode/keybindings.json \
     "$HOME/Library/Application Support/Cursor/User/"
   cp mcp.json ~/.cursor/mcp.json   # only if none exists there (it holds API keys locally)
   sed "s|~|$HOME|g" opencode.json > ~/.config/opencode/opencode.json
   ln -sfn "$PWD/../skills/.agents/skills" ~/.agents/skills
   ```

3. Manual steps: toolchains and logins below, then restart the terminal.

## File map

| Repo path                     | Installs to                                                  |
|-------------------------------|--------------------------------------------------------------|
| `zshrc`, `zprofile`, `.zshenv`| `~/.zshrc`, `~/.zprofile`, `~/.zshenv`                       |
| `git/gitconfig`               | `~/.gitconfig` (includes `~/.gitconfig.local`, see example)  |
| `ssh/config`                  | `~/.ssh/config` (0600)                                       |
| `.npmrc`, `.editorconfig`     | `~/`                                                         |
| `.config/zed/*`               | `~/.config/zed/`                                             |
| `.vscode/settings.json`, `.vscode/keybindings.json` | Cursor `User/` settings (and VS Code too, if present) |
| `extensions.json`             | Cursor extension list (51, matches source machine)           |
| `mcp.json`                    | `~/.cursor/mcp.json` (only if none exists — holds API keys)  |
| `opencode.json`               | `~/.config/opencode/opencode.json` (`~/` expanded to `$HOME` when copied) |
| `bin/git-line-history`        | `~/.local/bin/git-line-history` (Zed task, see `.config/zed/tasks.json`) |
| `.agents/skills`              | symlink to sibling `skills` repo                             |
| `Brewfile`                    | taps, formulae, casks, VS Code extensions, `uv` tool         |

## Not in this repo (by design)

- **Secrets**: npm token, Cursor MCP API keys, OpenCode `service.json`,
  `gh` tokens, SSH private keys. They existed only in local files on the
  source machine and were deliberately not copied — re-issue them on the
  new machine, and rotate the source ones (they sit in plaintext there).
- **Toolchain installers**: nvm/node, bun, rustup, opencode.
  (`pyenv` is referenced, guarded, in `zshrc`/`zprofile` but was not
  installed on the source machine.)
- **Non-Brewfile apps** on the source machine: eqMac, Loop, ProtonVPN,
  Blender, Dia, Antigravity, ChatGPT, PDFgear, ProjectLibre, Recordly,
  Rex, OpenChamber, Autofirma, Unzip, plus fonts in `~/Library/Fonts`.
  (`cursor`, `zed`, `raycast`, `orbstack`, `tailscale` casks were added
  to the `Brewfile` for transfer.)
- **macOS settings** (`defaults`): Dock, Finder, keyboard, trackpad, etc.
  were not captured; set those up manually on the new machine.

## Manual setup on the new machine

- `gh auth login` (personal account; login is per-machine, tokens never stored here)
- `ssh-keygen -t ed25519`, add the public key to GitHub, then
  `git config --global user.signingkey ~/.ssh/id_ed25519.pub`
  (repo gitconfig enables SSH signing; see `git/gitconfig.local.example`)
- `git lfs install`
- Add secrets locally only: npm token in `~/.npmrc`, API keys in `~/.cursor/mcp.json`

## Reconciliation notes (2026-12-21 sync)

- Zed: canonical settings moved to `.config/zed/settings.json` (the old
  repo-root `.zed/settings.json` was stale and in a path Zed never reads);
  machine-specific sandbox paths stripped. `tasks.json` added — without
  it the `cmd-alt-h` git-line-history keybinding does nothing.
- `zshrc` merged: live `BUN_INSTALL`/PATH, `~/.opencode/bin`, and an
  `EDITOR` that uses Cursor when present (live `code -w` pointed at a
  CLI that isn't installed). `.zshenv` (Rust) was missing from the repo.
- `gitconfig`: repo version kept (aliases, colors, SSH signing, gh
  credential helper) plus live `git-lfs` filter and `pull.rebase` settings.
  SSH signing needs a per-machine key — see `git/gitconfig.local.example`.
- `ssh/config`: merged OrbStack `Include` (live) with `maximus` host (repo).
- OpenCode: repo MCP servers kept (live config had none); skills path
  changed from a hardcoded absolute home path to `~/...` (expand on copy).
- Cursor settings/keybindings copied from live Cursor user settings
  (the repo's `.vscode/` files targeted an editor that isn't installed).
- Live-only, not ported: Python.framework 3.12 PATH and OrbStack shell
  init in `~/.zprofile` (OrbStack re-adds its own; brew Python + uv cover
  Python), duplicate `~/.profile`, CodeRabbit `machineId`.
