#!/bin/bash
option=$(printf "Pantalla completa\nVentana\nÁrea seleccionada" | rofi -dmenu -p "Captura" -theme ${HOME}/.config/rofi/screenshot/config.rasi)

case "$option" in
    "Pantalla completa")
        hyprshot -m output -o ~/pictures/screenshots/ -f $(date '+%d.%m.%Y-%H:%M:%S').png
        ;;
    "Ventana")
        hyprshot -m window -o ~/pictures/screenshots/ -f $(date '+%d.%m.%Y-%H:%M:%S').png
        ;;
    "Área seleccionada")
        hyprshot -m region -o ~/pictures/screenshots/ -f $(date '+%d.%m.%Y-%H:%M:%S').png
        ;;
esac