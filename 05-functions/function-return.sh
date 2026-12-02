#!/bin/bash

check_docker() {

    echo "Checking Docker service..."

    if systemctl is-active --quiet docker; then
        echo "Docker is running."
        return 0
    else
        echo "Docker is not running."
        return 1
    fi
}

echo "===== DOCKER VALIDATION ====="

if check_docker; then
    echo "SUCCESS: Deployment can continue."
else
    echo "ERROR: Deployment cannot continue."
fi

echo "Script execution completed!"
