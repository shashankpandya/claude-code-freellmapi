#!/usr/bin/env bash
# OPTIONAL: start the LiteLLM proxy on :4000 in front of FreeLLMAPI. Not needed for the direct path.
set -euo pipefail
command -v litellm >/dev/null || { echo "Install: pip install 'litellm[proxy]'"; exit 1; }
: "${FREELLMAPI_API_KEY:?Set FREELLMAPI_API_KEY to your unified key (freellmapi-...)}"
cfg="litellm-config.yaml"; [ -f "$cfg" ] || cfg="examples/litellm-config.yaml"
exec litellm --config "$cfg" --port 4000
