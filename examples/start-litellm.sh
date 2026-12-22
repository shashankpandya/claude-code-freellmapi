#!/usr/bin/env bash
# Start the LiteLLM proxy on port 4000 (Linux/macOS). Requires: pip install 'litellm[proxy]'
set -euo pipefail
command -v litellm >/dev/null || { echo "litellm not found. Install: pip install 'litellm[proxy]'"; exit 1; }
: "${FREELLMAPI_API_KEY:?Set FREELLMAPI_API_KEY first (export FREELLMAPI_API_KEY=...)}"
cfg="litellm-config.yaml"; [ -f "$cfg" ] || cfg="examples/litellm-config.yaml"
exec litellm --config "$cfg" --port 4000
