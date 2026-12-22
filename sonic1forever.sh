#!/bin/sh
set -euo pipefail;

mkdir -p "$XDG_DATA_HOME"
timestamp_file="$XDG_DATA_HOME/timestamp.txt"
touch "$timestamp_file"

#detect if Mods are installed and synced
if [ -d "$XDG_DATA_HOME/Mods" ]; then
  echo "Mods detected."
  last_modified=$(ls -lrt --time-style=+%s /app/share/SonicForever | tail -1 | awk '{print $6}')
  timestamp=$(cat "$timestamp_file")
  if [[ $timestamp -ne $last_modified  ]]; then
  	#purposely avoiding modconfig.ini here
    if rm -rf "$XDG_DATA_HOME/Mods/Sonic Forever" && cp -a "/app/share/SonicForever/Mods/Sonic Forever" "$XDG_DATA_HOME/Mods/Sonic Forever"; then
        echo "Mods updated."
        echo $last_modified > "$timestamp_file"
    else
        echo "Mods failed to update for some reason."
    fi
  fi
else
  if cp -a "/app/share/SonicForever/Mods" "$XDG_DATA_HOME/Mods"; then
    echo "Mods installed"
    created=$(ls -lrt --time-style=+%s /app/share/SonicForever | tail -1 | awk '{print $6}')
    echo $created > "$timestamp_file"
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
