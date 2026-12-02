#!/bin/bash

URLS=(
    "https://example.com"
    "https://github.com"
    "https://google.com"
)

echo "===== APPLICATION URL MONITORING ====="

for URL in "${URLS[@]}"
do
    echo "Checking URL: $URL"

    HTTP_CODE=$(curl -sS -L --max-time 10 -o /dev/null -w "%{http_code}" "$URL")

    if [ "$HTTP_CODE" -ge 200 ] && [ "$HTTP_CODE" -lt 400 ]; then
        echo "STATUS: HEALTHY"
        echo "HTTP Response: $HTTP_CODE"

    elif [ "$HTTP_CODE" -ge 400 ]; then
        echo "STATUS: APPLICATION ERROR"
        echo "HTTP Response: $HTTP_CODE"

    else
        echo "STATUS: UNREACHABLE"
        echo "HTTP Response: $HTTP_CODE"
    fi

    echo "------------------------------"
done

echo "URL monitoring completed!"
