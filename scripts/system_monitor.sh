#!/bin/bash

# Enterprise Linux Server Monitoring System

PROJECT_DIR="/home/prashant/opt/enterprise-monitoring"
CONFIG_FILE="$PROJECT_DIR/config/system_monitor.conf"
LOG_FILE="$PROJECT_DIR/logs/system_monitor.log"

# Load monitoring thresholds
if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "ERROR: Configuration file not found: $CONFIG_FILE"
    exit 1
fi

source "$CONFIG_FILE"

# Capture timestamp
DATE=$(date '+%Y-%m-%d %H:%M:%S')

# Measure CPU usage
CPU_USAGE=$(mpstat 1 1 | awk '/Average:/ && $2 == "all" {
    printf "%.2f", 100 - $NF
}')

# Measure memory usage
MEMORY_USAGE=$(free | awk '/Mem:/ {
    printf "%.2f", $3/$2 * 100
}')

# Measure root disk usage
DISK_USAGE=$(df -P / | awk 'NR==2 {
    gsub("%", "", $5)
    print $5
}')

# Validate measurements
if [[ -z "$CPU_USAGE" || -z "$MEMORY_USAGE" || -z "$DISK_USAGE" ]]; then
    echo "ERROR: Unable to collect system metrics"
    exit 1
fi

# Write monitoring results
{
    echo "======================================"
    echo "Timestamp: $DATE"
    echo "CPU Usage: ${CPU_USAGE}%"
    echo "Memory Usage: ${MEMORY_USAGE}%"
    echo "Disk Usage: ${DISK_USAGE}%"

    # Check CPU threshold
    if awk -v usage="$CPU_USAGE" -v limit="$CPU_THRESHOLD" \
        'BEGIN {exit !(usage > limit)}'; then
        echo "WARNING: High CPU usage!"
    fi

    # Check memory threshold
    if awk -v usage="$MEMORY_USAGE" -v limit="$MEMORY_THRESHOLD" \
        'BEGIN {exit !(usage > limit)}'; then
        echo "WARNING: High memory usage!"
    fi

    # Check disk threshold
    if awk -v usage="$DISK_USAGE" -v limit="$DISK_THRESHOLD" \
        'BEGIN {exit !(usage > limit)}'; then
        echo "WARNING: High disk usage!"
    fi

    echo "======================================"

} >> "$LOG_FILE"
