ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"


if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi
zinit ice as"command" from"gh-r" \
mkdir -p ~/.zfunc

zinit ice blockf;  zinit light zsh-users/zsh-completions

autoload -Uz compinit
compinit -C

zinit ice wait lucid; zinit light zsh-users/zsh-autosuggestions
zinit ice wait lucid; zinit light Aloxaf/fzf-tab
zinit ice wait lucid; zinit light zsh-users/zsh-syntax-highlighting

HISTFILE=~/.histfile
HISTSIZE=50000
SAVEHIST=50000
setopt appendhistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_find_no_dups
unsetopt beep
bindkey -e

zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls -- $realpath'

eval "$(fzf --zsh)"

if [[ "$TERM" == "xterm-ghostty" ]] && ! infocmp xterm-ghostty &>/dev/null; then
  export TERM=xterm-256color
fi

