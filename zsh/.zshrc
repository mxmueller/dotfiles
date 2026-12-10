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
