#!/usr/bin/env bash

set -euo pipefail

# Find the USB project directory
PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Define paths
SERVER="$PROJECT_DIR/runtime/linux/llama-server"
MODEL="$PROJECT_DIR/models/Llama-3.2-3B-Instruct-Q4_K_M.gguf"

HOST="127.0.0.1"
PORT="8080"

echo "======================================"
echo "       PORTABLE OFFLINE AI"
echo "======================================"
echo

# Check Linux runtime
if [[ ! -f "$SERVER" ]]; then
    echo "ERROR: Linux runtime not found!"
    echo "Expected: $SERVER"
    exit 1
fi

# Check AI model
if [[ ! -f "$MODEL" ]]; then
    echo "ERROR: AI model not found!"
    echo "Expected: $MODEL"
    exit 1
fi

# Check executable permission
if [[ ! -x "$SERVER" ]]; then
    echo "Linux server is not executable."
    echo "Run: chmod +x \"$SERVER\""
    exit 1
fi

echo "Model: Llama 3.2 3B Instruct"
echo "Server: http://$HOST:$PORT"
echo
echo "Starting local AI server..."
echo "Press Ctrl+C to stop."
echo

# Open browser after the server has time to start
if command -v xdg-open >/dev/null 2>&1; then
    (sleep 3; xdg-open "http://localhost:$PORT" >/dev/null 2>&1) &
fi

# Start the local AI server
exec "$SERVER" \
    -m "$MODEL" \
    -c 4096 \
    --host "$HOST" \
    --port "$PORT"