#!/bin/bash

ENV=$1
APPROVAL=$2
APP_NAME=$3

if [ "$ENV" = "production" ] && [ "$APPROVAL" = "yes" ] && [ -n "$APP_NAME" ]; then
    echo "SUCCESS: Production deployment validation passed"
    exit 0
else
    echo "ERROR: Production deployment validation failed"
    exit 1
fi
