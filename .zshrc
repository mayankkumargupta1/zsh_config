# ==============================================================================
# SoftShell — Required Dependencies Setup (Arch Linux)
# ==============================================================================
if [[ -f /etc/arch-release ]]; then
  _missing_pacman=()
  for _pkg in fzf zoxide starship pyenv fastfetch; do
    if ! command -v "$_pkg" >/dev/null 2>&1; then
      _missing_pacman+=("$_pkg")
    fi
  done

  _missing_aur=()
  if ! command -v wl-copy >/dev/null 2>&1; then
    _missing_aur+=("wl-clipboard")
  fi

  if [ ${#_missing_pacman[@]} -gt 0 ] || [ ${#_missing_aur[@]} -gt 0 ]; then
    echo "🐚 [SoftShell] Installing required dependencies for fresh setup..."
    if [ ${#_missing_pacman[@]} -gt 0 ]; then
      echo "  → Installing pacman packages: ${_missing_pacman[*]}"
      sudo pacman -S --noconfirm --needed "${_missing_pacman[@]}"
    fi
    if [ ${#_missing_aur[@]} -gt 0 ]; then
      if command -v yay >/dev/null 2>&1; then
        echo "  → Installing AUR packages with yay: ${_missing_aur[*]}"
        yay -S --noconfirm --needed "${_missing_aur[@]}"
      else
        echo "  → Installing with pacman: ${_missing_aur[*]}"
        sudo pacman -S --noconfirm --needed "${_missing_aur[@]}"
      fi
    fi
  fi
  unset _missing_pacman _missing_aur _pkg
fi

# ==============================================================================
# Oh My Zsh & Plugins Setup
# ==============================================================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
ZSH_CUSTOM="$ZSH/custom"

# Install Oh-My-Zsh if it doesn't exist
if [ ! -d "$ZSH" ]; then
  echo "Installing Oh-My-Zsh..."
  git clone https://github.com/ohmyzsh/ohmyzsh.git "$ZSH" >/dev/null 2>&1
fi

# Auto-fetch necessary plugins if they don't exist
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
  echo "Installing zsh-autosuggestions..."
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions" >/dev/null 2>&1
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
  echo "Installing zsh-syntax-highlighting..."
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" >/dev/null 2>&1
fi

# Auto-install Fastfetch configuration if it doesn't exist
if [ ! -d "$HOME/.config/fastfetch/.git" ]; then
  echo "Installing Fastfetch configuration..."
  mkdir -p "$HOME/.config"
  git clone git@github.com:mayankkumargupta1/fastfetch_config.git "$HOME/.config/fastfetch" 2>/dev/null || \
  git clone https://github.com/mayankkumargupta1/fastfetch_config.git "$HOME/.config/fastfetch" 2>/dev/null
fi

plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# ==============================================================================
# History Configuration
# ==============================================================================
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_ALL_DUPS
setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

# ==============================================================================
# Custom Functions
# ==============================================================================

# Automatically list directory contents upon changing directories
cd() {
  builtin cd "$@" && ls
}

# Fastfetch
alias fetch="fastfetch"

# ==============================================================================
# Execute on Startup
# ==============================================================================
fastfetch
export PATH="/home/mayank/.local/npm/bin:$PATH"
alias pro.affine.app="flatpak run pro.affine.app --password-store=\"gnome-libsecret\""
export SPARK_HOME=/opt/apache-spark
export PATH="$SPARK_HOME/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/home/mayank/.local/bin:$PATH"
export EDITOR=nvim
export VISUAL=nvim
