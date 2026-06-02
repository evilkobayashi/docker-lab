#!/bin/bash
set -e

echo "Building and starting docker-lab..."
docker compose build
docker compose up -d

echo ""
echo "Services running:"
docker compose ps
echo ""
echo "API available at: http://localhost:8080"
echo "Health check:    http://localhost:8080/health"
