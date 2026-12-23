# ================================
#  Neovim — environment setup
#  Config lives in: ~/.config/nvim -> $DOTFILES/nvim
# ================================

# ── PATH ───────────────────────────────────────────────────────────────────────
export PATH="$PATH:/usr/local/nvim/bin"

# ── Config directory ───────────────────────────────────────────────────────────
# Ensure XDG_CONFIG_HOME is set so nvim finds its config at ~/.config/nvim
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"

# ── Aliases ────────────────────────────────────────────────────────────────────
if command -v nvim &>/dev/null; then
  alias vi="nvim"
  alias vim="nvim"
  export EDITOR="nvim"
  export VISUAL="nvim"
fi
