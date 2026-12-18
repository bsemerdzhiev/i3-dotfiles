#!/bin/sh
# DisplayPort connector names can change between boots.
outputs=$(xrandr --query) || exit 1
dp=$(printf '%s\n' "$outputs" | awk '$1 ~ /^DP-[0-9]+$/ && $2 == "connected" { print $1; exit }')

# Apply the desk layout only when all three displays are connected.
[ -n "$dp" ] || exit 0
printf '%s\n' "$outputs" | awk '$1 == "HDMI-1-0" && $2 == "connected" { found=1 } END { exit !found }' || exit 0
printf '%s\n' "$outputs" | awk '$1 == "eDP-1" && $2 == "connected" { found=1 } END { exit !found }' || exit 0

xrandr --output "$dp" --auto --pos 0x0 \
  --output HDMI-1-0 --auto --primary --right-of "$dp" \
  --output eDP-1 --auto --right-of HDMI-1-0
