#!/bin/sh
# slack-update.sh - update Slackware-current (run as root)

if [ "$(id -u)" -ne 0 ]; then
    echo "ERROR: updating requires root, e.g.: su -c '$0'"
    exit 1
fi

slackpkg update || exit 1
slackpkg install-new
slackpkg upgrade-all
slackpkg new-config
# geninitrd
