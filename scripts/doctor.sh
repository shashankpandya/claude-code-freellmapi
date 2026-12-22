#!/usr/bin/env bash
# Checks Claude Code -> FreeLLMAPI (-> optional LiteLLM) and reports which hop is broken.
# Usage: ./scripts/doctor.sh [freellmapi_url] [model]      LITELLM=1 ./scripts/doctor.sh   (also check LiteLLM :4000)
FREE="${1:-http://localhost:3001}"; MODEL="${2:-claude-sonnet-4-5}"; LITE="${LITELLM_URL:-http://localhost:4000}"
KEY="${FREELLMAPI_API_KEY:-${ANTHROPIC_AUTH_TOKEN:-}}"; fail=0
ok(){ printf '\033[32m[ OK ]\033[0m %s\n' "$1"; }
bad(){ printf '\033[31m[FAIL]\033[0m %s\n       Fix: %s\n' "$1" "$2"; fail=$((fail+1)); }
hdr=(-H "anthropic-version: 2023-06-01"); [ -n "$KEY" ] && hdr+=(-H "Authorization: Bearer $KEY")
msg(){ curl -sS -m 90 "${hdr[@]}" -H 'content-type: application/json' \
  -d "{\"model\":\"$2\",\"max_tokens\":16,\"messages\":[{\"role\":\"user\",\"content\":\"Reply with: pong\"}]}" "$1/v1/messages"; }

command -v claude >/dev/null && ok "claude CLI installed" || bad "claude CLI missing" "npm install -g @anthropic-ai/claude-code"
[ -n "$KEY" ] && ok "unified key set" || bad "no key in FREELLMAPI_API_KEY / ANTHROPIC_AUTH_TOKEN" "copy it from the FreeLLMAPI dashboard, Keys page"
[ -z "${ANTHROPIC_API_KEY:-}" ] && ok "ANTHROPIC_API_KEY not set" || bad "ANTHROPIC_API_KEY is set" "unset ANTHROPIC_API_KEY (conflicts with ANTHROPIC_AUTH_TOKEN)"
curl -fsS -m 5 "${hdr[@]}" "$FREE/v1/models" >/dev/null && ok "FreeLLMAPI reachable ($FREE)" || bad "FreeLLMAPI not reachable ($FREE)" "start it and open $FREE; default port is 3001"
out=$(msg "$FREE" "$MODEL"); echo "$out" | grep -q '"type": *"message"' && ok "FreeLLMAPI /v1/messages round trip" || bad "/v1/messages failed: ${out:0:200}" "401 wrong key; 429/503 provider quota (add more provider keys); see docs: Common errors"
if [ "${LITELLM:-0}" = "1" ]; then
  curl -fsS -m 5 "$LITE/health/liveliness" >/dev/null && ok "LiteLLM reachable ($LITE)" || bad "LiteLLM not reachable ($LITE)" "start examples/start-litellm.sh"
  out=$(msg "$LITE" "claude-sonnet-4-0"); echo "$out" | grep -q '"type": *"message"' && ok "LiteLLM /v1/messages round trip" || bad "LiteLLM /v1/messages failed: ${out:0:200}" "check model_name in litellm-config.yaml"
fi
[ $fail -eq 0 ] && echo "All good." || { echo "$fail check(s) failed."; exit 1; }
