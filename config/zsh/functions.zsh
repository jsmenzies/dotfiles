reload() {
  if [[ -o login ]]; then
    exec zsh -l
  else
    exec zsh
  fi
}

function colourmap() {
  local i
  for i in {0..255}; do print -Pn "%K{$i}  %k%F{$i}${(l:3::0:)i}%f " ${${(M)$((i%6)):#3}:+$'\n'}; done
}

showenv() {
  printenv | sort
}

showpath() {
  print -rl -- ${(s/:/)PATH}
}

upgrade() {
  local failed=0
  if (( $# )); then
    print -u2 'Usage: upgrade'
    return 2
  fi
  if [[ $OSTYPE == linux* ]] && (( $+commands[apt-get] )); then
    sudo apt-get update && sudo apt-get upgrade -y || failed=$?
    (( failed == 130 )) && return 130
  fi
  if (( $+commands[brew] )); then
    brew update && brew upgrade || failed=$?
    (( failed == 130 )) && return 130
  fi
  mise upgrade --global || failed=$?
  (( failed == 130 )) && return 130
  if (( $+functions[antidote] )); then
    antidote update --bundles || failed=$?
  fi
  return $failed
}

cleanup() {
  if (( $# > 1 )) || [[ $# == 1 && $1 != --dry-run ]]; then
    print -u2 'Usage: cleanup [--dry-run]'
    return 2
  fi

  mise prune "$@" || return $?
  if (( $+commands[brew] )); then
    brew autoremove "$@" || return $?
    brew cleanup "$@" || return $?
  fi
  if [[ $OSTYPE == darwin* ]] && (( $+commands[mo] )); then
    mo clean "$@"
  fi
}
