#!/usr/bin/env bash
# Launch Claude Code against FreeLLMAPI.
#   ./examples/start-claude.sh              direct to FreeLLMAPI :3001 (recommended)
#   LITELLM=1 ./examples/start-claude.sh    through LiteLLM :4000
set -euo pipefail
: "${FREELLMAPI_API_KEY:?Set FREELLMAPI_API_KEY to your unified key (freellmapi-...)}"
unset ANTHROPIC_API_KEY   # conflicts with ANTHROPIC_AUTH_TOKEN
export ANTHROPIC_AUTH_TOKEN="$FREELLMAPI_API_KEY"
if [ "${LITELLM:-0}" = "1" ]; then
  export ANTHROPIC_BASE_URL="http://127.0.0.1:4000"
  export CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY=1
else
  export ANTHROPIC_BASE_URL="http://localhost:3001"   # server root, no /v1
  export CLAUDE_CODE_AUTO_MODE_SERVER=0
fi
echo "Claude Code -> $ANTHROPIC_BASE_URL"
exec claude "$@"
