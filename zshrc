# General environment
if [ -x /Applications/Zed.app/Contents/MacOS/cli ]; then
  export EDITOR='/Applications/Zed.app/Contents/MacOS/cli --wait'
else
  export EDITOR='nano'
fi

# Path management (preserve entries from .zprofile and deduplicate)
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

# NVM (add installed Node bin immediately; lazy-load nvm itself for fast shell startup)
export NVM_DIR="$HOME/.nvm"
if [ -d "$NVM_DIR/versions/node" ]; then
  _nvm_default_bin=("$NVM_DIR"/versions/node/*/bin(NnOn[-1]))
  [ -n "${_nvm_default_bin[1]}" ] && path=("${_nvm_default_bin[1]}" $path)
  unset _nvm_default_bin
fi
nvm() {
  unfunction nvm
  local nvm_sh="/opt/homebrew/opt/nvm/nvm.sh"
  [ -s "$nvm_sh" ] || nvm_sh="$NVM_DIR/nvm.sh"
  [ -s "$nvm_sh" ] && \. "$nvm_sh"
  local nvm_completion="/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
  [ -s "$nvm_completion" ] || nvm_completion="$NVM_DIR/bash_completion"
  [ -s "$nvm_completion" ] && \. "$nvm_completion"
  nvm "$@"
}

# Bun
export BUN_INSTALL="$HOME/.bun"
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# Aliases
alias sys='fastfetch'
alias ncu="bunx npm-check-updates@latest -i --format group"
