#!/usr/bin/env bash
# Start FreeLLMAPI on port 8082 (Linux/macOS). Requires: npm install -g freellmapi
set -euo pipefail
command -v fcc-server >/dev/null || { echo "fcc-server not found. Install: npm install -g freellmapi"; exit 1; }
export FCC_PORT="${FCC_PORT:-8082}"
exec fcc-server --config "${FCC_CONFIG:-.fcc_env}"
