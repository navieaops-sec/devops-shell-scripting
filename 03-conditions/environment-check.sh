#!/bin/bash

# Environment validation using if-elif-else

if [ "$#" -ne 1 ]; then
    echo "Usage: ./environment-check.sh <environment>"
    exit 1
fi

ENV=$1

if [ "$ENV" = "development" ]; then
    echo "Deploying to Development Environment"

elif [ "$ENV" = "testing" ]; then
    echo "Deploying to Testing Environment"

elif [ "$ENV" = "production" ]; then
    echo "Deploying to Production Environment"

else
    echo "ERROR: Invalid environment!"
    echo "Allowed environments: development, testing, production"
    exit 1
fi

echo "Environment validation completed!"
