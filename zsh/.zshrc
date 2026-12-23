# OPENSPEC:START
# OpenSpec shell completions configuration
fpath=("/Users/haddagart/.oh-my-zsh/custom/completions" $fpath)
autoload -Uz compinit
compinit
# OPENSPEC:END

# ================================
#  Environment
# ================================
export DOTFILES="$HOME/.dotfiles"

export EDITOR="${SSH_CONNECTION:+vim}"
export EDITOR="${EDITOR:-code}"

# ================================
#  Helper Functions
# ================================
source_if_exists() {
  [[ -r "$1" ]] && source "$1"
}

# ================================
#  Scripts
# ================================
ZSH_SCRIPTS=(
  aliases
  conda
  freeze
  go
  glow
  miniforge
  nvim
  nvm
  teaching
  # pyenv
)

for _script in "${ZSH_SCRIPTS[@]}"; do
  source_if_exists "$DOTFILES/zsh/byos/$_script.zsh"
done
unset _script

# ================================
#  Completions
# ================================
# Docker Desktop completions (macOS)
[[ -d "$HOME/.docker/completions" ]] && fpath=("$HOME/.docker/completions" $fpath)

autoload -Uz compinit && compinit

# ================================
#  Plugins
# ================================
# Option A: zap (faster, lightweight)
source_if_exists "$HOME/.local/share/zap/zap.zsh"
if typeset -f plug &>/dev/null; then
  while IFS= read -r _plugin; do
    [[ -z "$_plugin" || "$_plugin" =~ ^# ]] && continue
    plug "$_plugin"
  done < "$DOTFILES/zsh/plugins.txt"
  unset _plugin
fi

# Option B: oh-my-zsh (uncomment and comment out zap above)
# plugins=(git virtualenv z)
# source "$HOME/.oh-my-zsh/oh-my-zsh.sh"

# ================================
#  SSH / Keychain
# ================================
source_if_exists "$DOTFILES/keychain/init.sh"

# ================================
#  Prompt
# ================================
# Option A: Starship
if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
fi

# Option B: Powerlevel10k (uncomment and comment out starship above)
# source_if_exists "$HOME/.p10k.zsh"


# ================================
# Mise
# ================================
eval "$(mise activate zsh)"

# ================================
#  Tool PATH & Completions
# ================================




# Bun
export BUN_INSTALL="$HOME/.bun"
[[ -d "$BUN_INSTALL/bin" ]] && export PATH="$BUN_INSTALL/bin:$PATH"
source_if_exists "$BUN_INSTALL/_bun"

# Antigravity
[[ -d "$HOME/.antigravity/antigravity/bin" ]] && export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# Google Cloud SDK
source_if_exists "$HOME/Applications/google-cloud-sdk/path.zsh.inc"
source_if_exists "$HOME/Applications/google-cloud-sdk/completion.zsh.inc"
source_if_exists "$DOTFILES/zsh/byos/secrets.zsh"

# Terminal tools (fzf, zoxide, yazi, bat)
source_if_exists "$DOTFILES/zsh/byos/tui.zsh"
source_if_exists "$DOTFILES/zsh/byos/cheat.zsh"

# Atuin : to be reviewed again 
eval "$(atuin init zsh)"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<


# Added by Antigravity CLI installer
export PATH="/Users/haddagart/.local/bin:$PATH"

# Added by Antigravity IDE
export PATH="/Users/haddagart/.antigravity-ide/antigravity-ide/bin:$PATH"
export JAVA_HOME=$(/usr/libexec/java_home -v 17)
export PATH="$JAVA_HOME/bin:$PATH"

# Android SDK Environment Variables
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

# Added by Kiri: its docker and kiri commands (kiri setup --uninstall removes this)
case ":$PATH:" in *":$HOME/.kiri/bin:"*) ;; *) export PATH="$PATH:$HOME/.kiri/bin" ;; esac
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
eval "$(rbenv init - zsh)"
# oMLX: CLI shim path begin
case ":$PATH:" in
  *":$HOME/.omlx/bin:"*) ;;
  *) export PATH="$HOME/.omlx/bin:$PATH" ;;
esac
# oMLX: CLI shim path end
