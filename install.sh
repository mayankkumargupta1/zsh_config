#!/usr/bin/env bash
set -e

echo "🐚 [SoftShell] Setting up Zsh configuration..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Install required packages on Arch Linux
if [[ -f /etc/arch-release ]]; then
  echo "📦 Installing required dependencies via pacman..."
  sudo pacman -S --needed --noconfirm fzf zoxide starship pyenv fastfetch

  echo "📦 Installing wl-clipboard..."
  if command -v yay >/dev/null 2>&1; then
    yay -S --needed --noconfirm wl-clipboard
  else
    sudo pacman -S --needed --noconfirm wl-clipboard
  fi
fi

# 2. Symlink or copy .zshrc
echo "🔗 Linking .zshrc to $HOME/.zshrc..."
if [ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
  cp "$HOME/.zshrc" "$HOME/.zshrc.backup.$(date +%Y%m%d_%H%M%S)"
fi
ln -sf "$SCRIPT_DIR/.zshrc" "$HOME/.zshrc"

# 3. Clone Fastfetch configuration
if [ ! -d "$HOME/.config/fastfetch/.git" ]; then
  echo "🚀 Cloning SoftShell Fastfetch configuration..."
  mkdir -p "$HOME/.config"
  git clone git@github.com:mayankkumargupta1/fastfetch_config.git "$HOME/.config/fastfetch" 2>/dev/null || \
  git clone https://github.com/mayankkumargupta1/fastfetch_config.git "$HOME/.config/fastfetch" 2>/dev/null
fi

echo "✨ SoftShell Zsh environment is ready! Launch a new terminal or run 'zsh'."
