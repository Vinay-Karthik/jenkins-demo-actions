
set -Eeuo pipefail

CONTAINER_NAME="github-actions-demo"

echo "Checking for existing application container..."

docker rm -f "$CONTAINER_NAME" 2>/dev/null || true

echo "Existing application container removed, if present."
