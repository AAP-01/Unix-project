#!/bin/bash
# focus_mode.sh - Block distracting websites for the "student_work" user only
# Usage: sudo focus_mode.sh on    (block)
#        sudo focus_mode.sh off   (unblock)

USER_TO_BLOCK="student_work"
SITES="youtube.com discord.com twitch.tv crunchyroll.com netflix.com reddit.com store.steampowered.com"
GAMES="steam discord lutris"

if [ "$EUID" -ne 0 ]; then
    echo "Run with sudo"
    exit 1
fi

if [ "$1" = "on" ]; then
    for site in $SITES; do
        for ip in $(getent ahostsv4 "$site" | awk '{print $1}' | sort -u); do
            iptables -A OUTPUT -m owner --uid-owner "$USER_TO_BLOCK" -d "$ip" -j REJECT
        done
        echo "Blocked $site"
    done
    for game in $GAMES; do
        pkill -x "$game"
    done
    echo "$(date): focus ON" >> /var/log/focus_mode.log
elif [ "$1" = "off" ]; then
    iptables -S OUTPUT | grep -- "--uid-owner" | sed 's/^-A/-D/' | while read -r rule; do
        iptables $rule
    done
    echo "All sites unblocked"
    echo "$(date): focus OFF" >> /var/log/focus_mode.log
else
    echo "Usage: sudo $0 on|off"
fi
