#!/usr/bin/env bash
set -Eeuo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

SERVER="$PROJECT_DIR/runtime/linux/llama-server"
MODEL="$PROJECT_DIR/models/Llama-3.2-3B-Instruct-Q4_K_M.gguf"

HOST="127.0.0.1"
PORT="8080"
URL="http://$HOST:$PORT"
HEALTH_URL="$URL/health"
STARTUP_TIMEOUT=120

echo "======================================"
echo "       PORTABLE OFFLINE AI"
echo "======================================"
echo

if [[ ! -f "$SERVER" ]]; then
    echo "ERROR: Linux runtime not found: $SERVER" >&2
    exit 1
fi

if [[ ! -f "$MODEL" ]]; then
    echo "ERROR: AI model not found: $MODEL" >&2
    exit 1
fi

if [[ ! -x "$SERVER" ]]; then
    echo "ERROR: Linux server is not executable." >&2
    echo "Run: chmod +x runtime/linux/llama-server" >&2
    exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: curl is required for the server readiness check." >&2
    echo "Install curl using your distribution's package manager." >&2
    exit 1
fi

if (exec 3<>"/dev/tcp/$HOST/$PORT") 2>/dev/null; then
    exec 3>&-
    echo "ERROR: Port $PORT is already in use on $HOST." >&2
    echo "Stop the other service or change PORT in this launcher." >&2
    exit 1
fi

echo "Model: Llama 3.2 3B Instruct"
echo "Address: $URL"
echo "Starting inference server..."
echo "Waiting for model readiness (up to $STARTUP_TIMEOUT seconds)..."
echo

"$SERVER" \
    -m "$MODEL" \
    -c 4096 \
    --host "$HOST" \
    --port "$PORT" \
    --cors-origins localhost \
    --no-cors-credentials &
SERVER_PID=$!

cleanup() {
    if kill -0 "$SERVER_PID" 2>/dev/null; then
        kill "$SERVER_PID" 2>/dev/null || true
        wait "$SERVER_PID" 2>/dev/null || true
    fi
}
trap cleanup EXIT INT TERM

ready=0
for ((second = 1; second <= STARTUP_TIMEOUT; second++)); do
    if curl --silent --fail --output /dev/null "$HEALTH_URL"; then
        ready=1
        break
    fi

    if ! kill -0 "$SERVER_PID" 2>/dev/null; then
        echo
        echo "ERROR: llama-server exited before becoming ready." >&2
        exit 1
    fi

    sleep 1
done

if [[ "$ready" -ne 1 ]]; then
    echo
    echo "ERROR: Server did not become ready within $STARTUP_TIMEOUT seconds." >&2
    echo "Check runtime compatibility, model compatibility, and server output." >&2
    exit 1
fi

echo
echo "Server is ready. Opening the local interface..."

if command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$URL" >/dev/null 2>&1 &
elif command -v gio >/dev/null 2>&1; then
    gio open "$URL" >/dev/null 2>&1 &
else
    echo "Open this address in your browser: $URL"
fi

echo
echo "Keep this terminal open while using Portable Offline AI."
echo "Press Ctrl+C to stop the server."

wait "$SERVER_PID"
