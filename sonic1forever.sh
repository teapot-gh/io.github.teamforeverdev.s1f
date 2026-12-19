#!/bin/sh
set -euo pipefail;

mkdir -p "$XDG_DATA_HOME"

#detect if Mods are installed and synced
if [ -d "$XDG_DATA_HOME/Mods" ]; then
  echo "Mods detected."
  files_changed=$(find /app/share/SonicForever -mtime 1 | head -1)
  if [ -z "$files_changed" ]; then
    if rm -rf "$XDG_DATA_HOME/Mods" && cp -a "/app/share/SonicForever/Mods" "$XDG_DATA_HOME/Mods"; then
        echo "Mods updated."
    else
        echo "Mods failed to update for some reason."
    fi
  fi
else
  if cp -r "/app/share/SonicForever/Mods" "$XDG_DATA_HOME/Mods"; then
    echo "Mods installed"
  else
    echo "Flatpak install is probably broken."
    exit 1
  fi
fi

#detect if Data.rsdk is present.
if [ -f "$XDG_DATA_HOME/Data.rsdk" ]; then
  echo "Game found."
  cd "$XDG_DATA_HOME"
  /app/bin/RSDKv4+
else
  echo "Please place the game data in my data directory. Goodbye"
fi
