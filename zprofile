# Initialize pyenv when it is installed.
if command -v pyenv &>/dev/null; then
  eval "$(pyenv init --path)"
fi

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

# Ensure pipx / local bin is on PATH without duplicating entries.
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) export PATH="$PATH:$HOME/.local/bin" ;;
esac
