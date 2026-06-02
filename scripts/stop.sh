#!/bin/bash
set -e

echo "Stopping docker-lab..."
docker compose down
echo "All services stopped."
