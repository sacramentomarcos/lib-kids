#!/bin/sh
set -e

# Start the backend (runs in background)
cd /app/backend
pnpm run start &
BACKEND_PID=$!

echo "Started backend (pid=$BACKEND_PID)"

# Start nginx in foreground
nginx -g 'daemon off;'
