#!/bin/sh
# Power off cleanly when on battery and nearly empty
# Add script to cron:
# */5 * * * * /usr/local/sbin/low-battery.sh

bat=/sys/class/power_supply/BAT0
if [ "$(cat $bat/status)" = "Discharging" ] && [ "$(cat $bat/capacity)" -le 10 ]; then
    /sbin/shutdown -h now "Battery low"
fi

