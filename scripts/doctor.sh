#!/usr/bin/env bash
# Checks Claude Code -> LiteLLM -> FreeLLMAPI and reports which hop is broken.
# Usage: ./scripts/doctor.sh [freellmapi_url] [litellm_url] [model]
FREE="${1:-http://localhost:8082}"; LITE="${2:-http://localhost:4000}"; MODEL="${3:-claude-sonnet-4-0}"
KEY="${ANTHROPIC_AUTH_TOKEN:-}"; fail=0
ok(){ printf '\033[32m[ OK ]\033[0m %s\n' "$1"; }
bad(){ printf '\033[31m[FAIL]\033[0m %s\n       Fix: %s\n' "$1" "$2"; fail=$((fail+1)); }
auth=(); [ -n "$KEY" ] && auth=(-H "Authorization: Bearer $KEY")

command -v claude  >/dev/null && ok "claude CLI installed"  || bad "claude CLI missing"  "npm install -g @anthropic-ai/claude-code"
command -v litellm >/dev/null && ok "litellm installed"     || bad "litellm missing"     "pip install 'litellm[proxy]'"
curl -fsS -m 5 "$FREE/v1/models" >/dev/null && ok "FreeLLMAPI reachable ($FREE)" || bad "FreeLLMAPI not reachable ($FREE)" "start FreeLLMAPI and confirm the port"
curl -fsS -m 5 "$LITE/health/liveliness" >/dev/null && ok "LiteLLM reachable ($LITE)" || bad "LiteLLM not reachable ($LITE)" "start LiteLLM with your config"
curl -fsS -m 5 "${auth[@]}" "$LITE/v1/models" 2>/dev/null | grep -q "\"$MODEL\"" && ok "LiteLLM lists '$MODEL'" || bad "model '$MODEL' not listed" "add it to model_list in litellm-config.yaml"
out=$(curl -sS -m 60 "${auth[@]}" -H 'anthropic-version: 2023-06-01' -H 'content-type: application/json' \
  -d "{\"model\":\"$MODEL\",\"max_tokens\":16,\"messages\":[{\"role\":\"user\",\"content\":\"Reply with: pong\"}]}" "$LITE/v1/messages")
echo "$out" | grep -q '"type":"message"\|"type": "message"' && ok "/v1/messages round trip" || bad "/v1/messages failed: ${out:0:200}" "see TROUBLESHOOTING.md (401 key, 404 model name, 5xx provider pool)"
[ $fail -eq 0 ] && echo "All good." || { echo "$fail check(s) failed."; exit 1; }
