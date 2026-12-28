#!/bin/sh
# Time to empty, on battery only
cd /sys/class/power_supply/BAT0 || exit 1

if [ "$(cat status)" != "Discharging" ]; then
    echo "Not discharging"
    exit 0
fi

if [ -r energy_now ]; then
    now=energy_now rate_file=power_now
else
    now=charge_now rate_file=current_now
fi

left=$(cat $now)
rate=$(cat $rate_file 2>/dev/null)
rate=${rate#-}

# No rate reported: measure the drop over 5 minutes
if [ -z "$rate" ] || [ "$rate" -eq 0 ]; then
    echo "No current reading, measuring for 5 minutes..."
    sleep 300
    new=$(cat $now)
    rate=$(( (left - new) * 12 ))
    left=$new
fi

awk -v l="$left" -v r="$rate" 'BEGIN {
    if (r > 0) printf "%.1f hours to empty\n", l/r
    else print "No drop measured, try again later"
}'
