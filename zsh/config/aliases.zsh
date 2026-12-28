alias l='eza --all --long --icons --color=auto --no-permissions --octal-permissions'
alias yolo='git add . && git commit -m "vibing" && git push --set-upstream origin $(git rev-parse --abbrev-ref HEAD)'
alias gs='git status'
alias ac='autocommit --add --accept --push'
alias oc='opencode'
if [[ $OSTYPE == linux* ]] && ! (( $+commands[bat] )) && (( $+commands[batcat] )); then
  alias bat=batcat
fi
