#!/bin/bash

DIR="$(cd "$(dirname "$0")" && pwd)"

killall waybar 2>/dev/null

exec waybar -c "$DIR/config.jsonc" -s "$DIR/style.css"

