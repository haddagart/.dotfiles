# Teaching helpers: presenterm slides, vhs recordings
export PRESENTERM_CONFIG_FILE="$DOTFILES/presenterm/config.yaml"

# Copy a template without overwriting an existing file
_from_template() {
  [[ -e "$2" ]] && { print -u2 "$2 already exists"; return 1; }
  cp "$1" "$2" && print "created $2"
}

newdeck() { _from_template "$DOTFILES/presenterm/template.md" "${1:-slides}.md"; }

newtape() {
  local name="${1:-demo}"
  _from_template "$DOTFILES/vhs/template.tape" "$name.tape" &&
    sed -i.bak "s/^Output demo.gif/Output ${name:t}.gif/" "$name.tape" && rm "$name.tape.bak"
}
