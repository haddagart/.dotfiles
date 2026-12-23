# Terminal tools. Sourced after compinit and before atuin, so atuin keeps Ctrl+R.

# fzf: Ctrl+T inserts a file path
command -v fzf &>/dev/null && source <(fzf --zsh)

# zoxide: `z name` jumps to a visited folder, `zi` picks from a list
command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"

# yazi: `y` opens the file manager and stays in the folder you quit from
y() {
  local tmp="$(mktemp -t yazi-cwd.XXXXXX)" dir
  command yazi "$@" --cwd-file="$tmp"
  dir="$(<"$tmp")"
  [[ -n "$dir" && "$dir" != "$PWD" ]] && builtin cd -- "$dir"
  rm -f -- "$tmp"
}

# bat: Catppuccin, following the light or dark appearance
export BAT_THEME=auto
export BAT_THEME_LIGHT="Catppuccin Latte"
export BAT_THEME_DARK="Catppuccin Mocha"
