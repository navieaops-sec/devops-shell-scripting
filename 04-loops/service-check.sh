#!/bin/bash

SERVICES="ssh cron"

echo "===== SERVICE MONITORING ====="

for SERVICE in $SERVICES
do
    echo "Checking service: $SERVICE"

    if systemctl is-active --quiet "$SERVICE"; then
        echo "$SERVICE is RUNNING"
    else
        echo "$SERVICE is NOT RUNNING"
    fi

    echo "-------------------------"
done

echo "Service monitoring completed!"
