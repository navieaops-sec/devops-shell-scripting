#!/bin/bash

# Environment Variable Practice

export APP_NAME="payment-service"
export APP_ENV="development"
export APP_PORT=8080
echo "===== APPLICATION CONFIGURATION ====="
echo "Application Name: $APP_NAME"
echo "Environment: $APP_ENV"
echo "Application Port: $APP_PORT"
echo "===== CHILD PROCESS TEST ====="
bash -c 'echo "Child Process Application: $APP_NAME"'
echo "===== SCRIPT COMPLETED ====="
