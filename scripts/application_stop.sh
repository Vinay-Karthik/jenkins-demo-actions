#!/bin/bash
set -Eeuo pipefail

CONTAINER_NAME="github-actions-demo"

if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
    docker stop "$CONTAINER_NAME"
    docker rm "$CONTAINER_NAME"
    echo "Previous application container stopped and removed."
else
    echo "No existing application container found."
fi