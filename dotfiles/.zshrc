# Oh My Zsh location.
export ZSH="${ZSH:-$HOME/.oh-my-zsh}"

ZSH_THEME="${ZSH_THEME:-robbyrussell}"
plugins=(git)

[[ -r "$HOME/.config/shell/common.sh" ]] && source "$HOME/.config/shell/common.sh"
[[ -r "$HOME/.config/shell/private.sh" ]] && source "$HOME/.config/shell/private.sh"

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

if [[ -r "$HOME/.openclaw/completions/openclaw.zsh" ]]; then
  source "$HOME/.openclaw/completions/openclaw.zsh"
fi

if command -v starship >/dev/null 2>&1 && [[ "${DOTFILES_ENABLE_STARSHIP:-0}" == "1" ]]; then
  eval "$(starship init zsh)"
fi
