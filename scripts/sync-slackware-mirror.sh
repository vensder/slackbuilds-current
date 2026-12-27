#!/bin/sh
# Nightly sync of slackware64-current
# Add it to cron daily:
# ln -s /usr/local/sbin/sync-slackware-mirror /etc/cron.daily/sync-slackware-mirror

UPSTREAM="rsync://mirror.aarnet.edu.au/slackware/slackware64-current/"
DEST="/srv/mirror/slackware/slackware64-current/"
LOCK="/run/sync-slackware-mirror.lock"

mkdir -p "$DEST"

exec > /var/log/slackware-mirror.log 2>&1

exec flock -n "$LOCK" rsync -av \
    --delete --delete-after --delay-updates \
    --no-o --no-g --safe-links \
    --timeout=60 --contimeout=30 \
    --exclude='/source/' \
    "$UPSTREAM" "$DEST"

