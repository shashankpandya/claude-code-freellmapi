#!/usr/bin/env bash
# Start FreeLLMAPI (dashboard + API on http://localhost:3001).
# First time? Install it first: see docs "Quickstart". Set FREELLMAPI_DIR if not in ~/freellmapi.
set -euo pipefail
dir="${FREELLMAPI_DIR:-$HOME/freellmapi}"
[ -d "$dir" ] || { echo "FreeLLMAPI not found at $dir. Install: curl -fsSL https://freellmapi.co/install.sh | bash"; exit 1; }
cd "$dir"
if command -v docker >/dev/null && [ -f docker-compose.yml ]; then
  docker compose up -d
  echo "Dashboard + API: http://localhost:3001   Logs: docker compose logs -f freellmapi"
else
  echo "Docker not available; starting from source (Node.js 20.18+ and a .env with ENCRYPTION_KEY required)..."
  exec npm run dev
fi
