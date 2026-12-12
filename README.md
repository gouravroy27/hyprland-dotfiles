# hyprland-dotfiles

Linux desktop customization for **Hyprland (Wayland)** + **Kitty** + **Fastfetch**, paired with four custom `1920×1080` PNG wallpapers.

---

## What's Included

- **Fastfetch configuration** (`.config/fastfetch/config.jsonc`) with aligned **Hardware** and **Software** tree panels, coral/crimson accents, single-root disk reporting (`/`), and a bottom `circle` color palette.
- **Scroll-glitch fix for Kitty:** Replaces `"type": "kitty-icat"` + animated GIF (`pfp_anim.gif`) with native `"type": "kitty"` + static PNG (`.config/quickshell/imgs/pfp3.png`), so the logo renders inline in the terminal cell grid and scrolls cleanly with command output.
- **4 Custom `1920×1080` PNG Wallpapers** (`wallpapers/`):
  - `suede-topographic.png` — Deep oxblood/suede (`#18070b`) grain with rose-crimson and ivory topographic contour lines.
  - `mountain-twilight.png` — Dark misty mountain ridges at twilight with a crescent moon and subtle crimson-amber horizon glow.
  - `knight-eclipse.png` — Monochrome ink-and-wash lone knight on a cliff beneath an eclipse sky with oxblood accents.
  - `tokyo-night-rain.png` — Rainy midnight Tokyo street corner with cyan, violet, and warm amber reflections.
- **Automated installer** (`install.sh`) with automatic backup of any existing Fastfetch config.

---

## Device Screenshots

### Desktop (Hyprland + Vertical Quickshell Bar)
![desktop](screenshots/desktop.png)

### Fastfetch in Kitty
![fastfetch-kitty](screenshots/fastfetch-kitty.png)

### Calendar, Quick Toggles & Notifications Side Panel
![calendar-sidepanel](screenshots/calendar-sidepanel.png)

### Control Panels (Network / WiFi, Bluetooth, Audio & System)

| Network / WiFi | Bluetooth |
| :---: | :---: |
| ![wifi-settings](screenshots/wifi-settings.png) | ![bluetooth-settings](screenshots/bluetooth-settings.png) |

| Sound / Audio | System & Telemetry |
| :---: | :---: |
| ![sound-settings](screenshots/sound-settings.png) | ![system-battery-settings](screenshots/system-battery-settings.png) |

---

## Wallpaper Previews

| `suede-topographic.png` | `mountain-twilight.png` |
| :---: | :---: |
| ![suede-topographic](wallpapers/suede-topographic.png) | ![mountain-twilight](wallpapers/mountain-twilight.png) |

| `knight-eclipse.png` | `tokyo-night-rain.png` |
| :---: | :---: |
| ![knight-eclipse](wallpapers/knight-eclipse.png) | ![tokyo-night-rain](wallpapers/tokyo-night-rain.png) |

---

## Requirements

| Component | Recommended Version | Notes |
| --- | --- | --- |
| **OS / Compositor** | Linux + Hyprland (Wayland) | Works on Pop!_OS, Arch, Ubuntu, Fedora |
| **Terminal** | `kitty >= 0.45.0` | Required for native `kitty` graphics protocol |
| **System Fetch** | `fastfetch >= 2.57.1` | JSONC schema support |
| **Font** | Any **Nerd Font** (e.g. `JetBrainsMono Nerd Font`) | Required for Hardware/Software box icons |
| **Wallpaper Daemon** | `swww` or `hyprpaper` (optional) | To apply the PNGs on Hyprland |

### Installing Dependencies

**Ubuntu / Pop!_OS / Debian:**
```bash
sudo apt update && sudo apt install -y kitty fastfetch
```

**Arch Linux:**
```bash
sudo pacman -S kitty fastfetch ttf-jetbrains-mono-nerd swww
```

---

## Installation

### Quick Install

```bash
git clone https://github.com/gouravroy27/hyprland-dotfiles.git
cd hyprland-dotfiles
chmod +x install.sh
./install.sh
```

`install.sh` will:
1. Back up any existing `~/.config/fastfetch/config.jsonc` (with a timestamp).
2. Copy `.config/fastfetch/config.jsonc` → `~/.config/fastfetch/config.jsonc`.
3. Copy `.config/quickshell/imgs/pfp3.png` → `~/.config/quickshell/imgs/pfp3.png`.
4. Copy all 4 PNG wallpapers → `~/Pictures/Wallpapers/`.

### Manual Install

```bash
mkdir -p ~/.config/fastfetch ~/.config/quickshell/imgs ~/Pictures/Wallpapers
cp .config/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
cp .config/quickshell/imgs/pfp3.png ~/.config/quickshell/imgs/pfp3.png
cp wallpapers/*.png ~/Pictures/Wallpapers/
```

---

## Applying Wallpapers in Hyprland

Using **`swww`**:
```bash
swww-daemon &
swww img ~/Pictures/Wallpapers/suede-topographic.png --transition-type grow
```

Using **`hyprpaper`** (`~/.config/hypr/hyprpaper.conf`):
```ini
preload = ~/Pictures/Wallpapers/suede-topographic.png
wallpaper = ,~/Pictures/Wallpapers/suede-topographic.png
```

---

## Fastfetch Scroll-Glitch Fix Explained

Using `"type": "kitty-icat"` with an animated `.gif` spawns `kitten icat`, which can leave a floating graphics layer that drifts or stays pinned when scrolling or running commands. Switching to:

```jsonc
"logo": {
  "type": "kitty",
  "source": "~/.config/quickshell/imgs/pfp3.png",
  "width": 34,
  "height": 17
}
```

renders the PNG natively through Kitty's inline graphics protocol so it scrolls cleanly with the terminal buffer.

---

## License

[MIT](LICENSE)
