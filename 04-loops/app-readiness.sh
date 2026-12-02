#!/bin/bash

URL="https://example.com"
ATTEMPT=1
MAX_ATTEMPTS=5

echo "===== APPLICATION READINESS CHECK ====="

until curl -sS -L --max-time 5 -o /dev/null "$URL"; do

    echo "Application is not reachable yet."
    echo "Retry attempt: $ATTEMPT"

    if [ "$ATTEMPT" -ge "$MAX_ATTEMPTS" ]; then
        echo "CRITICAL: Application failed to become ready."
        exit 1
    fi

    ATTEMPT=$((ATTEMPT + 1))
    sleep 2

done

echo "SUCCESS: Application is reachable."
exit 0
