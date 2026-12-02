#!/bin/bash

LOG_FILE="/var/log/mode_time.log"
EMAIL="richardlife101@gmail.com"

PROD_MINS=$(grep -c "productive" "$LOG_FILE" 2>/dev/null)
PROD_MINS=${PROD_MINS:-0}

GAME_MINS=$(grep -c "gamer" "$LOG_FILE" 2>/dev/null)
GAME_MINS=${GAME_MINS:-0}

PROD_HRS=$((PROD_MINS / 60))
PROD_REM=$((PROD_MINS % 60))

GAME_HRS=$((GAME_MINS / 60))
GAME_REM=$((GAME_MINS % 60))

REPORT="Subject: Weekly Study vs. Gaming Report

Here is your time summary:
- Productive Mode (student_work): ${PROD_HRS}h ${PROD_REM}m (${PROD_MINS} minutes)
- Gamer Mode (personal_play): ${GAME_HRS}h ${GAME_REM}m (${GAME_MINS} minutes)"

echo "$REPORT"
echo "$REPORT" | msmtp "$EMAIL"

> "$LOG_FILE"
