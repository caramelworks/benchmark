#!/bin/bash
set -e
cd "$(dirname "$0")"

echo "=== Building and starting services ==="
docker compose up -d --build laravel laravel-rust caramel

echo ""
echo "=== Waiting for services to start ==="
sleep 5

echo ""
echo "=== Running benchmark ==="
docker compose run --rm wrk

echo ""
echo "=== Stopping services ==="
docker compose down
