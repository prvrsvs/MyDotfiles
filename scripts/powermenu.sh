#!/usr/bin/env bash

theme="$HOME/.config/rofi/themes/powermenu_theme.rasi"
uptime="$(uptime -p | sed -e 's/up //g')"

# Opciones (todos de Material Design Icons para mismo ancho y centrado exacto)
lock='󰌾'
suspend=' 󰤄 '
logout=' 󰍃 '
reboot=' 󰜉 '
shutdown=' 󰐥 '

rofi_cmd() {
    rofi -dmenu \
         -p "Goodbye ${USER}" \
         -mesg "Uptime: $uptime" \
         -theme "$theme"
}

chosen="$(printf "%s\n%s\n%s\n%s\n%s\n" "$lock" "$suspend" "$logout" "$reboot" "$shutdown" | rofi_cmd)"

case "$chosen" in
    "$shutdown")
        systemctl poweroff
        ;;
    "$reboot")
        systemctl reboot
        ;;
    "$lock")
        hyprlock
        ;;
    "$suspend")
        playerctl pause 2>/dev/null
        wpctl set-mute @DEFAULT_AUDIO_SINK@ 1 2>/dev/null
        systemctl suspend
        ;;
    "$logout")
        niri msg action quit
        ;;
esac
