#!/bin/bash
set -Eeuo pipefail

APP_DIR="/opt/github-actions-demo"

mkdir -p "$APP_DIR"
chmod 755 "$APP_DIR"

echo "Production deployment directory is ready."