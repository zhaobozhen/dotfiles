[[ -r "$HOME/.config/shell/common.sh" ]] && source "$HOME/.config/shell/common.sh"
[[ -r "$HOME/.config/shell/private.sh" ]] && source "$HOME/.config/shell/private.sh"
[[ -f "$HOME/fig-export/dotfiles/dotfile.bash" ]] && source "$HOME/fig-export/dotfiles/dotfile.bash"

if command -v starship >/dev/null 2>&1 && [[ "${DOTFILES_ENABLE_STARSHIP:-0}" == "1" ]]; then
  eval "$(starship init bash)"
fi
