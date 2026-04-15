#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOST="${SCANNER_REPORT_HOST:-127.0.0.1}"
PORT="${SCANNER_REPORT_PORT:-8765}"

if command -v python3 >/dev/null 2>&1; then
  PYTHON_BIN="python3"
elif command -v python >/dev/null 2>&1; then
  PYTHON_BIN="python"
else
  echo "Python 3 not found. Install python3 and try again." >&2
  exit 1
fi

cd "$SCRIPT_DIR"

echo "Starting Scanner Report web UI on http://${HOST}:${PORT}/"
echo "If the browser does not open automatically, open this URL manually."

exec "$PYTHON_BIN" scanner_report.py --web --host "$HOST" --port "$PORT" "$@"
