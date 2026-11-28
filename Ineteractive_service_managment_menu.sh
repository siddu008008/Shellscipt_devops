#!/bin/bash

SERVICE="nginx"

# Only root can manage services
if [ "$EUID" -ne 0 ]; then
    echo "Please run using sudo"
    exit 1
fi

while true
do

    echo ""
    echo "===== SERVICE MANAGEMENT ====="
    echo "1. Check Service"
    echo "2. Start Service"
    echo "3. Stop Service"
    echo "4. Restart Service"
    echo "5. Exit"

    read -p "Enter your choice: " CHOICE

    case "$CHOICE" in

        1)
            systemctl status "$SERVICE" --no-pager
            ;;

        2)
            systemctl start "$SERVICE"
            echo "Service started"
            ;;

        3)
            systemctl stop "$SERVICE"
            echo "Service stopped"
            ;;

        4)
            systemctl restart "$SERVICE"
            echo "Service restarted"
            ;;

        5)
            echo "Exiting..."
            break
            ;;

        *)
            echo "Invalid choice! Try again."
            ;;

    esac

done
