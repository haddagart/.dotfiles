# Glow with a Catppuccin theme that follows the macOS appearance:
# Latte in light mode, Mocha in dark mode.
glow() {
  # Leave piped output and other systems to glow's own detection
  if [[ "$OSTYPE" != darwin* || ! -t 1 ]]; then
    command glow "$@"
    return
  fi

  local flavor=latte
  [[ "$(defaults read -g AppleInterfaceStyle 2>/dev/null)" == Dark ]] && flavor=mocha
  command glow --style "$DOTFILES/charm/glow/catppuccin-$flavor.json" "$@"
}

# qq (quick question): aichat with rendered Markdown (the answer appears once it is complete)
#   qq "how do I undo the last commit?"
#   qq -f error.log "what causes this?"
qq() { aichat --no-stream "$@" | glow -; }
