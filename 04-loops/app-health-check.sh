#!/bin/bash

URL="https://example.com"
MAX_ATTEMPTS=5
ATTEMPT=1

echo "===== APPLICATION HEALTH CHECK ====="

while [ "$ATTEMPT" -le "$MAX_ATTEMPTS" ]
do
    echo "Health check attempt: $ATTEMPT"

    HTTP_CODE=$(curl -sS -L --max-time 5 -o /dev/null -w "%{http_code}" "$URL")

    if [ "$HTTP_CODE" -ge 200 ] && [ "$HTTP_CODE" -lt 400 ]; then
        echo "SUCCESS: Application is healthy."
        echo "HTTP Status: $HTTP_CODE"
        exit 0
    else
        echo "Application is not healthy yet."
    fi

    ATTEMPT=$((ATTEMPT + 1))

    sleep 2
done

echo "CRITICAL: Application health check failed."
exit 1
