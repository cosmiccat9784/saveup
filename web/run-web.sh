#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

echo "Serving SaveUp web demo at http://localhost:8080"
python3 -m http.server 8080
