#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

SERVER="$PROJECT_DIR/runtime/linux/llama-server"
MODEL="$PROJECT_DIR/models/Llama-3.2-3B-Instruct-Q4_K_M.gguf"

HOST="127.0.0.1"
PORT="8080"

echo "======================================"
echo "       PORTABLE OFFLINE AI"
echo "======================================"

if [[ ! -f "$SERVER" ]]; then
    echo "ERROR: Linux runtime not found!"
    exit 1
fi

if [[ ! -f "$MODEL" ]]; then
    echo "ERROR: AI model not found!"
    exit 1
fi

if [[ ! -x "$SERVER" ]]; then
    echo "ERROR: Linux server is not executable!"
    exit 1
fi

echo "Model: Llama 3.2 3B Instruct"
echo "Address: http://localhost:$PORT"
echo "Starting AI server..."

if command -v xdg-open >/dev/null 2>&1; then
    (sleep 3; xdg-open "http://localhost:$PORT" >/dev/null 2>&1) &
fi

exec "$SERVER" \
    -m "$MODEL" \
    -c 4096 \
    --host "$HOST" \
    --port "$PORT" \
    --cors-origins localhost \
    --no-cors-credentials
