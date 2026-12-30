#!/bin/sh
# Nightly sync of slackware64-current

UPSTREAM="rsync://mirror.aarnet.edu.au/slackware/slackware64-current/"
DEST="/srv/mirror/slackware/slackware64-current/"
LOCK="/run/sync-slackware-mirror.lock"


mkdir -p "$DEST"

exec > /var/log/slackware-mirror.log 2>&1

echo ''
echo '-------------------------'
echo ''
echo "Starting script at $(date)"

flock -n "$LOCK" rsync -av \
    --delete --delete-after --delay-updates \
    --no-o --no-g --safe-links \
    --timeout=60 --contimeout=30 \
    --exclude='/source/' \
    "$UPSTREAM" "$DEST"

echo ''
echo "Finished at $(date)"
echo '============================='
echo ''

