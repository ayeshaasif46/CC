#!/usr/bin/env bash

BACKENDS=("web-1:10.0.10.200" "web-2:10.0.10.129" "web-3:10.0.10.180")
LOG_FILE="/var/log/backend-health.log"

while true; do
    for backend in "${BACKENDS[@]}"; do
        NAME="${backend%%:*}"
        IP="${backend##*:}"

        if curl -fsS --connect-timeout 3 "http://$IP/" -o /dev/null; then
            echo "$(date '+%Y-%m-%d %H:%M:%S') $NAME ($IP): HEALTHY" | tee -a "$LOG_FILE"
        else
            echo "$(date '+%Y-%m-%d %H:%M:%S') ALERT: $NAME ($IP): FAILED" | tee -a "$LOG_FILE"
        fi
    done
    sleep 30
done
