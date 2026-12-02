#!/bin/bash

# Deployment script with input validation

if [ "$#" -ne 2 ]; then
    echo "Usage: ./deploy-validate.sh <environment> <application>"
    echo "Example: ./deploy-validate.sh production payment-service"
    exit 1
fi

APP_ENV=$1
APP_NAME=$2

echo "===== DEPLOYMENT DETAILS ====="
echo "Environment: $APP_ENV"
echo "Application: $APP_NAME"

echo "Deployment configuration completed!"
