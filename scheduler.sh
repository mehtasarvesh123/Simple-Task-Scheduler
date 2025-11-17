#!/bin/bash
# ===============================================
# Interactive Task Scheduler
# Run a command after a delay or at a specified time
# Author: Sarvesh
# ===============================================

show_menu() {
    clear
    echo "==============================================="
    echo "         SIMPLE TASK SCHEDULER                  "
    echo "==============================================="
    echo "1) Schedule a command after a delay (in seconds)"
    echo "2) Schedule a command at a specific time (HH:MM)"
    echo "3) Exit"
    echo "-----------------------------------------------"
}

schedule_delay() {
    read -p "Enter delay in seconds: " DELAY
    if ! [[ "$DELAY" =~ ^[0-9]+$ ]]; then
        echo "Invalid delay. Please enter a positive number."
        sleep 2
        return
    fi

    read -p "Enter the command to execute: " COMMAND
    echo "Scheduled command to run after $DELAY seconds..."
    sleep "$DELAY"
    echo "Running command now:"
    bash -c "$COMMAND"
}

schedule_time() {
    read -p "Enter target time (HH:MM, 24-hour format): " TARGET_TIME
    TODAY=$(date +%F)
    CURRENT_SEC=$(date +%s)
    TARGET_SEC=$(date -d "$TODAY $TARGET_TIME" +%s 2>/dev/null)

    if [ -z "$TARGET_SEC" ]; then
        echo "Invalid time format. Use HH:MM (24-hour format)."
        sleep 2
        return
    fi

    if [ "$TARGET_SEC" -le "$CURRENT_SEC" ]; then
        TARGET_SEC=$((TARGET_SEC + 86400))
        echo "Time has already passed today. Scheduling for tomorrow."
    fi

    DELAY=$((TARGET_SEC - CURRENT_SEC))
    read -p "Enter the command to execute: " COMMAND
    echo "Scheduled command to run in $DELAY seconds (at $TARGET_TIME)..."
    sleep "$DELAY"
    echo "Running command now:"
    bash -c "$COMMAND"
}

while true; do
    show_menu
    read -p "Choose an option [1-3]: " CHOICE

    case "$CHOICE" in
        1) schedule_delay ;;
        2) schedule_time ;;
        3) echo "Exiting..."; exit 0 ;;
        *) echo "Invalid option! Please choose 1, 2, or 3."; sleep 1 ;;
    esac

    echo
    read -p "Press Enter to return to the menu..."
done


