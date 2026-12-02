#!/bin/bash

# Deployment script using command-line arguments

APP_ENV=$1
APP_NAME=$2

echo "===== DEPLOYMENT DETAILS ====="
echo "Script Name: $0"
echo "Environment: $APP_ENV"
echo "Application: $APP_NAME"
echo "Total Arguments: $#"

echo "Deployment configuration completed!"
