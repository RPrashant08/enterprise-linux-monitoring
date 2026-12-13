#!/bin/bash

# Enterprise Linux Server Auto-Healing System

PROJECT_DIR="/home/prashant/opt/enterprise-monitoring"
LOG_FILE="$PROJECT_DIR/logs/auto_heal.log"
SERVICE="nginx"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

# Check whether Nginx is running
if systemctl is-active --quiet "$SERVICE"; then

    echo "[$DATE] STATUS: Nginx is running normally." >> "$LOG_FILE"

else

    echo "[$DATE] ALERT: Nginx is stopped. Attempting recovery." >> "$LOG_FILE"

    # Attempt to restart Nginx
    if systemctl restart "$SERVICE"; then

        echo "[$DATE] SUCCESS: Nginx restarted successfully." >> "$LOG_FILE"

    else

        echo "[$DATE] ERROR: Nginx restart failed." >> "$LOG_FILE"

    fi

fi
