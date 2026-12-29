#!/bin/bash
set -Eeuo pipefail

HEALTH_URL="http://localhost:8080/display"
MAX_ATTEMPTS=30
SLEEP_SECONDS=10

echo "Checking application health..."

for attempt in $(seq 1 "$MAX_ATTEMPTS"); do
    if curl --fail --silent "$HEALTH_URL" >/dev/null; then
        echo "Application health check passed."
        exit 0
    fi

    echo "Attempt $attempt/$MAX_ATTEMPTS failed. Retrying..."
    sleep "$SLEEP_SECONDS"
done

echo "Application health check failed."
exit 1