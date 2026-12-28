typeset -U path
if [[ -z $HOMEBREW_PREFIX || ! -x $HOMEBREW_PREFIX/bin/brew ]]; then
  for brew_bin in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew /usr/local/bin/brew "${commands[brew]}"; do
    if [[ -x $brew_bin ]]; then
      eval "$("$brew_bin" shellenv zsh)"
      break
    fi
  done
  unset brew_bin
fi
if [[ -n $HOMEBREW_PREFIX ]]; then
  path=("$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin" $path)
fi
path=("$HOME/.local/bin" $path)
