#!/bin/bash
# pomodoro.sh - 50 min study / 10 min break popups
# Usage: pomodoro.sh        (stop with Ctrl+C)

STUDY=50    # minutes
BREAK=10    # minutes
round=1

while true; do
    notify-send "Pomodoro" "Round $round: Study time! Focus for $STUDY minutes."
    echo "$(date '+%H:%M') Round $round - studying"
    sleep $((STUDY * 60))

    notify-send "Pomodoro" "Break time! Rest for $BREAK minutes."
    echo "$(date '+%H:%M') Round $round - break"
    sleep $((BREAK * 60))

    round=$((round + 1))
done
