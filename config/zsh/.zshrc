if [[ ! -o login ]]; then
  source "$ZDOTDIR/.zprofile"
fi

if [[ -z $SSH_CONNECTION && -z $SSH_CLIENT && -S "$HOME/.1password/agent.sock" ]]; then
  export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"
fi

HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000
mkdir -p "${HISTFILE:h}"
setopt HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS HIST_SAVE_NO_DUPS SHARE_HISTORY

source "$ZDOTDIR/aliases.zsh"
source "$ZDOTDIR/functions.zsh"

autoload -Uz compinit
compinit
zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
if (( $+commands[carapace] )); then
  export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
  source <(carapace _carapace)
fi
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi
if (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi
if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi

for antidote_file in "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/antidote/share/antidote/antidote.zsh" \
    /usr/{local/,}share/antidote/antidote.zsh "$XDG_DATA_HOME/antidote/antidote.zsh"; do
  if [[ -f $antidote_file ]]; then
    source "$antidote_file"
    antidote load
    break
  fi
done
unset antidote_file

if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi
