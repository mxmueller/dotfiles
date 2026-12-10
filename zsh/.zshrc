# Homebrew on PATH (also for non-login shells)
if [[ -x /opt/homebrew/bin/brew ]] && ! command -v brew &>/dev/null; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi

# Homebrew completions
if type brew &>/dev/null; then
  FPATH="$(brew --prefix)/share/zsh/site-functions:$FPATH"
fi
autoload -Uz compinit && compinit

# History
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS

export EDITOR=nvim
alias vim=nvim
alias lg=lazygit

# fzf keybindings (Ctrl-R, Ctrl-T)
source <(fzf --zsh)

# Prompt
eval "$(starship init zsh)"
