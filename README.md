# 🐚 SoftShell — Zsh Configuration

The official [Zsh](https://www.zsh.org/) environment for **SoftShell**, a modern desktop shell experience.

Includes automated dependency management for fresh Arch Linux setups, Oh My Zsh plugins, modern CLI tools (`fzf`, `zoxide`, `starship`, `pyenv`, `wl-clipboard`), and seamless integration with the **SoftShell Fastfetch** configuration.

---

## 📦 Required Dependencies (Arch Linux)

When setting up on a fresh Arch installation, the following packages are required:

| Package | Source | Purpose |
| :--- | :--- | :--- |
| `fzf` | `pacman` | Fuzzy finder for command-line search |
| `zoxide` | `pacman` | Smarter `cd` navigation |
| `starship` | `pacman` | Fast, customizable cross-shell prompt |
| `pyenv` | `pacman` | Simple Python version management |
| `fastfetch` | `pacman` | System info tool with SoftShell branding |
| `wl-clipboard` | `yay` / AUR | Wayland clipboard manager (`wl-copy`, `wl-paste`) |

*(All of these packages are automatically checked and installed on fresh Arch installations).*

---

## 🚀 Quick Install

### One-Command Setup:
```bash
git clone git@github.com:mayankkumargupta1/zsh_config.git ~/.config/zsh
cd ~/.config/zsh
./install.sh
```

Or via HTTPS:
```bash
git clone https://github.com/mayankkumargupta1/zsh_config.git ~/.config/zsh
cd ~/.config/zsh
./install.sh
```

### What the installer does:
1. Installs all required pacman and AUR packages (`fzf`, `zoxide`, `starship`, `pyenv`, `fastfetch`, `wl-clipboard`).
2. Backs up and symlinks `.zshrc` to `~/.zshrc`.
3. Auto-clones the [SoftShell Fastfetch configuration](https://github.com/mayankkumargupta1/fastfetch_config) into `~/.config/fastfetch`.
4. Clones Oh My Zsh and plugins (`zsh-autosuggestions`, `zsh-syntax-highlighting`).

---

## 🔗 Integrated Ecosystem

- **Fastfetch**: [`fastfetch_config`](https://github.com/mayankkumargupta1/fastfetch_config) (custom Kitty image logo, responsive scaling, pastel modules)
- **Desktop Shell**: [`SoftShell`](https://github.com/mayankkumargupta1/SoftShell) (Quickshell-powered desktop environment)
