#!/bin/bash
SERVICE=${1:-api}
echo "Streaming logs for: $SERVICE (Ctrl+C to stop)"
docker compose logs -f "$SERVICE"
