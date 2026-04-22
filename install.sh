#!/bin/bash
set -e

# Colors
BLUE='\033[0;34m'
GRAY='\033[0;90m'
WHITE='\033[0;97m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${BLUE}::${NC} $1"; }
step()  { echo -e "${WHITE}=> ${NC}$1"; }
warn()  { echo -e "${RED}!  ${NC}$1"; }
done_() { echo -e "${GRAY}   done${NC}"; }

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo -e "${BLUE}  necrych dotfiles${NC}"
echo -e "${GRAY}  gray-black-blue minimal hyprland setup${NC}"
echo ""

# ─── Packages ───────────────────────────────────────────

info "Installing packages..."

PACMAN_PKGS=(
    # WM & core
    hyprland hyprpaper hyprlock hypridle
    # Bar & notifications
    waybar swaync
    # Launcher & clipboard
    rofi-wayland cliphist wl-clipboard
    # Terminal & shell
    kitty fish starship
    # Screenshots & recording
    grim slurp swappy
    # Fonts
    ttf-jetbrains-mono-nerd noto-fonts
    # Theme & cursor & icons
    graphite-gtk-theme bibata-cursor-theme-bin papirus-icon-theme
    # System
    bluez bluez-utils blueman
    brightnessctl playerctl gammastep
    nm-connection-editor pavucontrol
    # File manager
    dolphin
    # Utils
    fastfetch btop cava eza
    # Qt
    qt6ct
)

AUR_PKGS=(
    google-chrome
)

# Filter only uninstalled packages
PACMAN_TO_INSTALL=()
for pkg in "${PACMAN_PKGS[@]}"; do
    if ! pacman -Qi "$pkg" &>/dev/null; then
        PACMAN_TO_INSTALL+=("$pkg")
    fi
done

if [ ${#PACMAN_TO_INSTALL[@]} -gt 0 ]; then
    step "pacman: ${PACMAN_TO_INSTALL[*]}"
    sudo pacman -S --needed --noconfirm "${PACMAN_TO_INSTALL[@]}"
    done_
else
    step "pacman: all packages already installed"
fi

# AUR
if command -v yay &>/dev/null; then
    AUR_HELPER="yay"
elif command -v paru &>/dev/null; then
    AUR_HELPER="paru"
else
    AUR_HELPER=""
fi

if [ -n "$AUR_HELPER" ]; then
    AUR_TO_INSTALL=()
    for pkg in "${AUR_PKGS[@]}"; do
        if ! pacman -Qi "$pkg" &>/dev/null; then
            AUR_TO_INSTALL+=("$pkg")
        fi
    done

    if [ ${#AUR_TO_INSTALL[@]} -gt 0 ]; then
        step "AUR ($AUR_HELPER): ${AUR_TO_INSTALL[*]}"
        $AUR_HELPER -S --needed --noconfirm "${AUR_TO_INSTALL[@]}"
        done_
    fi
else
    warn "No AUR helper found (yay/paru). Skipping AUR packages."
    warn "Install manually: ${AUR_PKGS[*]}"
fi

# ─── Backup ─────────────────────────────────────────────

info "Backing up existing configs..."

BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

CONFIGS=(
    hypr waybar rofi swaync kitty fish fastfetch
    btop cava swappy gammastep gtk-3.0 gtk-4.0 qt6ct
    chromium-theme sddm-theme Vencord spicetify
    "Code/User"
)

for dir in "${CONFIGS[@]}"; do
    if [ -e "$HOME/.config/$dir" ]; then
        step "backup: $dir"
        cp -r "$HOME/.config/$dir" "$BACKUP_DIR/"
    fi
done

if [ -f "$HOME/.config/starship.toml" ]; then
    cp "$HOME/.config/starship.toml" "$BACKUP_DIR/"
fi

done_

# ─── Link configs ───────────────────────────────────────

info "Installing configs..."

# .config directories
for dir in hypr waybar rofi swaync kitty fish fastfetch btop cava swappy gammastep gtk-3.0 gtk-4.0 qt6ct chromium-theme sddm-theme; do
    step "config: $dir"
    rm -rf "$HOME/.config/$dir"
    cp -r "$DOTFILES/config/$dir" "$HOME/.config/$dir"
done

# Nested configs
for dir in Vencord/themes spicetify/Themes/necrych-dark "Code/User"; do
    step "config: $dir"
    mkdir -p "$HOME/.config/$(dirname "$dir")"
    rm -rf "$HOME/.config/$dir"
    cp -r "$DOTFILES/config/$dir" "$HOME/.config/$dir"
done

# starship.toml
step "config: starship.toml"
cp "$DOTFILES/config/starship.toml" "$HOME/.config/starship.toml"

done_

# ─── Scripts ────────────────────────────────────────────

info "Installing scripts..."

mkdir -p "$HOME/.local/bin"
for script in "$DOTFILES"/local/bin/*; do
    name=$(basename "$script")
    step "script: $name"
    cp "$script" "$HOME/.local/bin/$name"
    chmod +x "$HOME/.local/bin/$name"
done

done_

# ─── PATH ───────────────────────────────────────────────

info "Ensuring ~/.local/bin is in PATH..."

# Add to .zshenv so Hyprland and non-interactive shells see it too
if [ -f "$HOME/.zshenv" ]; then
    if ! grep -q '\.local/bin' "$HOME/.zshenv"; then
        echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshenv"
        step "added to .zshenv"
    else
        step ".zshenv already has ~/.local/bin"
    fi
else
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshenv"
    step "created .zshenv with PATH"
fi

done_

# ─── Services ───────────────────────────────────────────

info "Enabling services..."

step "bluetooth"
sudo systemctl enable --now bluetooth 2>/dev/null || true

done_

# ─── Wallpapers ─────────────────────────────────────────

info "Setting up wallpapers directory..."

mkdir -p "$HOME/Изображения/Wallpapers"
mkdir -p "$HOME/Изображения/Screenshots"

done_

# ─── SDDM (optional) ───────────────────────────────────

echo ""
read -rp "$(echo -e "${BLUE}::${NC} Install SDDM theme and switch from GDM? [y/N] ")" sddm_answer
if [[ "$sddm_answer" =~ ^[Yy]$ ]]; then
    info "Setting up SDDM..."

    if ! pacman -Qi sddm &>/dev/null; then
        sudo pacman -S --noconfirm sddm
    fi

    sudo mkdir -p /usr/share/sddm/themes/necrych-dark
    sudo cp "$DOTFILES"/config/sddm-theme/* /usr/share/sddm/themes/necrych-dark/

    sudo mkdir -p /etc/sddm.conf.d
    echo -e "[Theme]\nCurrent=necrych-dark\n\n[General]\nInputMethod=" | sudo tee /etc/sddm.conf.d/theme.conf > /dev/null

    sudo systemctl disable gdm 2>/dev/null || true
    sudo systemctl enable sddm
    step "SDDM will be active after reboot"
    done_
fi

# ─── Done ───────────────────────────────────────────────

echo ""
echo -e "${BLUE}  Installation complete!${NC}"
echo ""
echo -e "${GRAY}  Notes:${NC}"
echo -e "${GRAY}  - Backup saved to: $BACKUP_DIR${NC}"
echo -e "${GRAY}  - Chrome theme: open chrome://extensions → load unpacked → ~/.config/chromium-theme${NC}"
echo -e "${GRAY}  - Add wallpapers to: ~/Изображения/Wallpapers/${NC}"
echo -e "${GRAY}  - Reboot or re-login to apply all changes${NC}"
echo ""
