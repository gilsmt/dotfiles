# General environment
CASE_SENSITIVE="true"
if command -v cursor >/dev/null 2>&1; then
  export EDITOR='cursor -w'
elif command -v code >/dev/null 2>&1; then
  export EDITOR='code -w'
fi

# Path management
typeset -U path PATH
path=(
  /opt/homebrew/opt/postgresql@18/bin
  /opt/homebrew/sbin
  /opt/homebrew/bin
  /usr/local/bin
  $path
  "$HOME/.bun/bin"
  "$HOME/.opencode/bin"
  "$HOME/.local/bin"
)
export PATH

# Package managers
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
export BUN_INSTALL="$HOME/.bun"
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# Restore shim precedence after other tools have changed PATH.
if command -v pyenv &>/dev/null; then
  eval "$(pyenv init - zsh)"
fi

# Aliases
alias sys='fastfetch'
alias ncu="bunx npm-check-updates@latest -i --format group"
