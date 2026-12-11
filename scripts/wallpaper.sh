#!/usr/bin/env bash

# Carpeta donde guardas tus fondos (ajusta esta ruta si es distinta)
WALL_DIR="$HOME/MyDotfiles/wallpapers"

# Elige una imagen aleatoria distinta a la actual
IMG=$(find "$WALL_DIR" -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" \) | shuf -n 1)

# Aplica el fondo con awww y actualiza el enlace para hyprlock
if [ -n "$IMG" ]; then
  awww img "$IMG" --transition-type grow --transition-pos 0.5,0.5 --transition-fps 60
  ln -sf "$IMG" "$HOME/.current_wallpaper"
matugen image "$IMG" -m dark -t scheme-tonal-spot --source-color-index 0
fi
