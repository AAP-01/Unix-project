#!/bin/bash

LOG_FILE="/var/log/mode_time.log"

# Check who is currently logged in
if who | grep -q "student_work"; then
    echo "productive" >> "$LOG_FILE"
elif who | grep -q "personal_play"; then
    echo "gamer" >> "$LOG_FILE"
fi


