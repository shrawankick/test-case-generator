#!/usr/bin/env bash
# Spin up the entire local development stack.

set -e

# Start infrastructure
echo "Starting infrastructure services…"
pushd infra >/dev/null
docker compose up -d
popd >/dev/null

# Start backend API
echo "Starting backend API…"
pushd backend/src/Api >/dev/null
dotnet run &
API_PID=$!
popd >/dev/null

# Start worker
echo "Starting background worker…"
pushd backend/src/Worker >/dev/null
dotnet run &
WORKER_PID=$!
popd >/dev/null

# Start frontend
echo "Starting frontend…"
pushd frontend/web >/dev/null
npm install
npm run dev &
FRONT_PID=$!
popd >/dev/null

# Wait for all background processes
wait $API_PID $WORKER_PID $FRONT_PID