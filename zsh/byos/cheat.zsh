# cheat: small cheatsheets with a gum menu and search. Sheets: docs/cheats/*.md
# Source after compinit so Tab completion works.

_CHEAT_DIR="$DOTFILES/docs/cheats"
_CHEAT_ORDER=(files git system python ai teach keys)

# Topic names: the usual ones first, then any you added
_cheat_topics() {
  local -a all=("$_CHEAT_DIR"/*.md(N:t:r))
  print -rl -- ${_CHEAT_ORDER:*all} ${all:|_CHEAT_ORDER}
}

# "command <tab> description <tab> [topic]" for every entry
_cheat_lines() {
  local t line rest
  for t in $(_cheat_topics); do
    while IFS= read -r line; do
      [[ "$line" == '- `'*'`'* ]] || continue
      rest="${line#- \`}"
      print -r -- "${rest%%\`*}"$'\t'"${rest#*\` }"$'\t'"[$t]"
    done < "$_CHEAT_DIR/$t.md"
  done
}

_cheat_show() { glow "$_CHEAT_DIR/$1.md"; }

_cheat_menu() {
  if ! command -v gum &>/dev/null; then
    print "Topics:"; _cheat_topics | sed 's/^/  cheat /'
    return
  fi
  local t title choice
  local -a items
  for t in $(_cheat_topics); do
    IFS= read -r title < "$_CHEAT_DIR/$t.md"
    items+=("${title#\# }|$t")
  done
  choice=$(gum choose --header "Cheat what? (search: cheat search)" --height 12 \
    --cursor.foreground 5 --label-delimiter "|" $items) || return 0
  _cheat_show "$choice"
}

_cheat_search() {
  command -v gum &>/dev/null || { print -u2 "needs gum: brew install gum"; return 1; }
  local pick
  pick=$(_cheat_lines | column -t -s $'\t' |
    gum filter --placeholder "type to search, Enter copies" --height 15 --value "$*") || return 0
  # Recover the exact command, without the padding
  local cmd desc tag
  while IFS=$'\t' read -r cmd desc tag; do
    [[ "$pick" == "$cmd  "*"$desc"*"$tag" ]] || continue
    command -v pbcopy &>/dev/null && print -rn -- "$cmd" | pbcopy
    print -r -- "copied: $cmd"
    return
  done < <(_cheat_lines)
}

# Tool pages: short (tldr), full (manual or --help), web (cheat.sh)
_cheat_tool_ok() {
  [[ "$1" =~ '^[A-Za-z0-9_][A-Za-z0-9_.+-]*$' ]] ||
    { print -u2 "not a tool name: $1"; return 1; }
}

_cheat_short() {
  command -v tldr &>/dev/null || { print -u2 "needs tldr: brew install tlrc"; return 1; }
  command tldr "$1" 2>/dev/null ||
    { print -u2 "no short page for '$1'. Try: cheat full $1"; return 1; }
  print "\nMore: cheat full $1  |  cheat web $1"
}

_cheat_full() {
  _cheat_tool_ok "$1" || return 1
  if command man -w "$1" &>/dev/null; then
    command man "$1"
  elif (( $+commands[$1] )); then
    # No manual page: ask the program itself
    command "$1" --help </dev/null 2>&1 | command less -RFX
  else
    print -u2 "no manual for '$1'. Try: cheat web $1"
    return 1
  fi
}

# Sends only the tool name to cheat.sh. Pages are written by its community.
_cheat_web() {
  _cheat_tool_ok "$1" || return 1
  curl -fsS --max-time 15 "https://cheat.sh/$1" | command less -RFX
}

# Pick one of the tools you installed with Homebrew
_cheat_tools() {
  command -v gum &>/dev/null || { print -u2 "needs gum: brew install gum"; return 1; }
  local tool
  tool=$(brew leaves 2>/dev/null | sed 's|.*/||' |
    gum filter --placeholder "pick a tool" --height 15) || return 0
  _cheat_short "$tool" || _cheat_full "$tool"
}

_cheat_edit() {
  [[ "$1" =~ '^[a-z0-9_-]+$' && -f "$_CHEAT_DIR/$1.md" ]] ||
    { print -u2 "usage: cheat edit <topic>"; return 1; }
  ${=EDITOR:-vim} "$_CHEAT_DIR/$1.md"
}

_cheat_new() {
  [[ "$1" =~ '^[a-z0-9_-]+$' && ! "$1" =~ '^(search|find|edit|new|help|full|web|tools)$' ]] ||
    { print -u2 "usage: cheat new <name>  (a-z, 0-9, - or _)"; return 1; }
  local file="$_CHEAT_DIR/$1.md"
  [[ -e "$file" ]] && { print -u2 "$1 exists: cheat edit $1"; return 1; }
  printf '# %s: short title\n\n## Top 3\n- `command` what it does\n\n## More\n' "${(C)1}" > "$file"
  ${=EDITOR:-vim} "$file"
}

cheat() {
  case "$1" in
    "")     _cheat_menu ;;
    search) shift; _cheat_search "$@" ;;
    find)
      shift
      [[ -n "$*" ]] || { print -u2 "usage: cheat find <word>"; return 1; }
      local found="$(_cheat_lines | command grep -iF -- "$*")"
      [[ -n "$found" ]] || { print -u2 "nothing found for: $*"; return 1; }
      print -r -- "$found" | column -t -s $'\t' ;;
    full)   _cheat_full "$2" ;;
    web)    _cheat_web "$2" ;;
    tools)  _cheat_tools ;;
    edit)   _cheat_edit "$2" ;;
    new)    _cheat_new "$2" ;;
    help|-h|--help)
      print -r -- "cheat               menu
cheat <topic>       open a sheet
cheat <tool>        short examples (also: cheat git commit)
cheat full <tool>   full manual
cheat web <tool>    community cheatsheet (online)
cheat tools         pick from your Homebrew tools
cheat find <word>   matching lines
cheat search        fuzzy search, Enter copies
cheat edit <topic>  change a sheet
cheat new <name>    add a sheet" ;;
    *)
      if [[ $# == 1 && "$1" =~ '^[a-z0-9_-]+$' && -f "$_CHEAT_DIR/$1.md" ]]; then
        _cheat_show "$1"
      else
        # Not a topic: treat it as a tool, e.g. "git commit" -> git-commit
        local tool="${(j:-:)@}"
        _cheat_tool_ok "$tool" && _cheat_short "$tool"
      fi ;;
  esac
}

_cheat() {
  (( CURRENT == 2 )) && compadd -- $(_cheat_topics) search find edit new help full web tools
  (( CURRENT == 3 )) && [[ $words[2] == (full|web) ]] && _command_names -e
  (( CURRENT == 3 )) && [[ $words[2] == edit ]] && compadd -- $(_cheat_topics)
}
(( $+functions[compdef] )) && compdef _cheat cheat
