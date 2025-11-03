#!/bin/bash
# ===============================================
# Simple Task Scheduler
# Run a command after a delay or at a specified time
# Author: <Sarvesh>
# ===============================================

# Usage:
#   ./scheduler.sh --delay 30 "echo 'Hello World'"
#   ./scheduler.sh --time "14:30" "echo 'Run at 2:30 PM'"
# ===============================================

# Function to print help message
show_help() {
    echo "Usage:"
    echo "  $0 --delay <seconds> <command>"
    echo "  $0 --time <HH:MM> <command>"
    echo
    echo "Examples:"
    echo "  $0 --delay 10 \"echo 'Hello after 10 seconds'\""
    echo "  $0 --time 18:30 \"echo 'It is 6:30 PM'\""
}

# Check for minimum arguments
if [ $# -lt 3 ]; then
    show_help
    exit 1
fi

# Parse options
case "$1" in
    --delay)
        DELAY="$2"
        shift 2
        COMMAND="$@"
        echo "Scheduled command to run after $DELAY seconds..."
        sleep "$DELAY"
        echo "Running command now:"
        eval "$COMMAND"
        ;;
    --time)
        TARGET_TIME="$2"
        shift 2
        COMMAND="$@"

        # Convert target time and current time to seconds since midnight
        CURRENT_SEC=$(date +%s)
        TARGET_SEC=$(date -d "$TARGET_TIME" +%s 2>/dev/null)

        if [ -z "$TARGET_SEC" ]; then
            echo "Invalid time format. Use HH:MM (24-hour format)."
            exit 1
        fi

        # If target time already passed today, schedule for tomorrow
        if [ "$TARGET_SEC" -le "$CURRENT_SEC" ]; then
            TARGET_SEC=$((TARGET_SEC + 86400))
            echo "Time has already passed today. Scheduling for tomorrow."
        fi

        DELAY=$((TARGET_SEC - CURRENT_SEC))
        echo "Scheduled command to run in $DELAY seconds (at $TARGET_TIME)..."
        sleep "$DELAY"
        echo "Running command now:"
        eval "$COMMAND"
        ;;
    *)
        show_help
        exit 1
        ;;
esac
