# dotfiles

Minimal gray-black-blue Hyprland setup for Arch Linux.

## Screenshot

<!-- TODO: add screenshot -->

## What's included

| Component | Tool |
|---|---|
| WM | Hyprland |
| Bar | Waybar |
| Launcher | Rofi (Wayland) |
| Notifications | SwayNC |
| Terminal | Kitty |
| Shell | Fish + Starship |
| Lock screen | Hyprlock |
| Idle | Hypridle |
| Wallpaper | Hyprpaper |
| File manager | Dolphin |
| Browser | Google Chrome (custom dark theme + transparency) |
| GTK theme | Graphite-blue-Dark |
| Cursor | Bibata-Modern-Classic |
| System monitor | btop (custom theme) |
| Audio visualizer | Cava |
| Fetch | Fastfetch |
| Night light | Gammastep |
| Bluetooth | Blueman |
| Screenshots | Grim + Slurp + Swappy |
| Login manager | SDDM (optional, custom theme) |
| Discord theme | Vencord CSS |
| Spotify theme | Spicetify |
| VS Code | Custom color overrides |

## Color palette

| Role | Hex |
|---|---|
| Background | `#0e0e12` |
| Surface | `#1a1a22` |
| Overlay | `#2a2c36` |
| Text | `#a0a8b8` |
| Muted | `#4a4e5a` |
| Accent | `#5b9bf8` |
| Accent light | `#8ab4f8` |
| Error | `#e06070` |

## Keybinds

| Bind | Action |
|---|---|
| `Super+Q` / `Super+Return` | Terminal (kitty) |
| `Super+B` | Browser (Chrome) |
| `Super+E` | File manager (Dolphin) |
| `Super+D` | Launcher (rofi) |
| `Super+C` | Close window |
| `Super+F` | Fullscreen |
| `Super+M` | Maximize |
| `Super+Shift+Space` | Toggle floating |
| `Super+V` | Clipboard history |
| `Super+T` | Switch wallpaper |
| `Super+L` | Lock screen |
| `Super+Shift+E` | Power menu |
| `Super+Shift+S` | Screenshot (region, edit) |
| `Print` | Screenshot (full, edit) |
| `Super+1..0` | Workspaces |
| `Super+Space` / `Alt+Shift` | Switch keyboard layout (EN/RU) |

### Touchpad gestures

| Gesture | Action |
|---|---|
| 3 fingers swipe L/R | Switch workspace |
| 3 fingers swipe U/D | Maximize toggle |
| 4 fingers swipe U | Open launcher |
| 4 fingers swipe D | Close window |
| 4 fingers swipe L/R | Workspace left/right |

## Install

```bash
git clone https://github.com/necrych/dotfiles.git ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

The script will:
1. Install all required packages (pacman + AUR)
2. Backup existing configs
3. Copy new configs
4. Install scripts to `~/.local/bin`
5. Enable bluetooth service
6. Optionally set up SDDM

After install:
- Add wallpapers to `~/Изображения/Wallpapers/`
- Chrome theme: `chrome://extensions` -> load unpacked -> `~/.config/chromium-theme`
- Reboot or re-login

## Dependencies

- Arch Linux
- AUR helper (yay or paru)
- JetBrainsMono Nerd Font
