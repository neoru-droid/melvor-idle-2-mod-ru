#!/usr/bin/env bash
# Melvor Idle 2: Runic Master's Chest v1.0 [EN / RU] - Steam Deck / Linux Installer
set -euo pipefail

APPID="3218350"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

find_game_dir() {
  local roots=(
    "$HOME/.local/share/Steam/steamapps/common/Melvor Idle 2"
    "$HOME/.steam/steam/steamapps/common/Melvor Idle 2"
    "/run/media/mmcblk0p1/steamapps/common/Melvor Idle 2"
  )
  for d in "${roots[@]}"; do
    if [[ -f "$d/Melvor2.exe" ]]; then
      echo "$d"
      return 0
    fi
  done
  return 1
}

GAME_DIR="${1:-}"
UNINSTALL=0
if [[ "$GAME_DIR" == "--uninstall" ]]; then
  UNINSTALL=1
  GAME_DIR="${2:-}"
fi

if [[ -z "$GAME_DIR" ]]; then
  GAME_DIR="$(find_game_dir || true)"
fi

if [[ -z "$GAME_DIR" || ! -f "$GAME_DIR/Melvor2.exe" ]]; then
  echo "Game folder with Melvor2.exe not found."
  echo "Usage: ./install-steamdeck.sh \"/path/to/Melvor Idle 2\""
  echo "   or: ./install-steamdeck.sh --uninstall \"/path/to/Melvor Idle 2\""
  exit 1
fi

if [[ "$UNINSTALL" -eq 1 ]]; then
  rm -f "$GAME_DIR/winmm.dll" "$GAME_DIR/Melvor2MasterChest.dll"
  echo "Removed Runic Master's Chest from: $GAME_DIR"
  echo "Remember to clear WINEDLLOVERRIDES from Steam Launch Options if no longer needed."
  exit 0
fi

cp -f "$SCRIPT_DIR/winmm.dll" "$GAME_DIR/winmm.dll"
cp -f "$SCRIPT_DIR/Melvor2MasterChest.dll" "$GAME_DIR/Melvor2MasterChest.dll"
echo "Installed Runic Master's Chest v1.0 [EN / RU] into: $GAME_DIR"
echo ""
echo "IMPORTANT for Steam Deck / Proton:"
echo "In Steam -> Melvor Idle 2 -> Properties -> Launch Options, set:"
echo '  WINEDLLOVERRIDES="winmm=n,b" %command%'
echo ""
echo "Open overlay in-game: F1 or L3 + R3 (gamepad)."
