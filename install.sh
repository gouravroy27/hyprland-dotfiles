#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FASTFETCH_DIR="${HOME}/.config/fastfetch"
IMGS_DIR="${HOME}/.config/quickshell/imgs"
WALLPAPER_DIR="${HOME}/Pictures/Wallpapers"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

echo "==> Checking optional dependencies..."
for cmd in fastfetch kitty; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "  [warn] '$cmd' not found in PATH. Install it before running fastfetch."
  else
    echo "  [ok]   $cmd ($(command -v "$cmd"))"
  fi
done

mkdir -p "$FASTFETCH_DIR" "$IMGS_DIR" "$WALLPAPER_DIR"

if [ -e "${FASTFETCH_DIR}/config.jsonc" ] || [ -L "${FASTFETCH_DIR}/config.jsonc" ]; then
  BACKUP="${FASTFETCH_DIR}/config.jsonc.bak.${TIMESTAMP}"
  echo "==> Backing up existing fastfetch config to ${BACKUP}"
  mv "${FASTFETCH_DIR}/config.jsonc" "$BACKUP"
fi

echo "==> Installing fastfetch config..."
cp "${REPO_DIR}/.config/fastfetch/config.jsonc" "${FASTFETCH_DIR}/config.jsonc"
cp "${REPO_DIR}/.config/quickshell/imgs/pfp3.png" "${IMGS_DIR}/pfp3.png"

echo "==> Installing 1920x1080 PNG wallpapers to ${WALLPAPER_DIR}..."
cp "${REPO_DIR}"/wallpapers/*.png "${WALLPAPER_DIR}/"

echo ""
echo "Done! Run 'fastfetch' inside Kitty to verify."
echo "Wallpapers installed in: ${WALLPAPER_DIR}"
