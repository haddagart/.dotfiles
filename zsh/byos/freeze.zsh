# Code images for slides, in Catppuccin colors.
#   slide file.py             -> file.png (Latte, for light slides)
#   slide -d file.py          -> file.png (Mocha, for dark slides)
# Extra freeze options go after the file name.
slide() {
  local style=light
  [[ "$1" == -d ]] && { style=dark; shift; }
  if [[ ! -f "$1" ]]; then
    print -u2 "usage: slide [-d] <file> [freeze options]"
    return 1
  fi

  local file="$1"
  shift
  freeze "$file" --config "$DOTFILES/charm/freeze/$style.json" --output "${file:t:r}.png" "$@" </dev/null
}
