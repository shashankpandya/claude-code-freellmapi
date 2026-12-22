# Launch Claude Code against FreeLLMAPI.
#   .\examples\start-claude.ps1              direct to FreeLLMAPI :3001 (recommended)
#   .\examples\start-claude.ps1 -LiteLLM     through LiteLLM :4000
# Needs your unified key: $env:FREELLMAPI_API_KEY = "freellmapi-..."
param([switch]$LiteLLM)
if (-not $env:FREELLMAPI_API_KEY) { Write-Host "Set `$env:FREELLMAPI_API_KEY to your unified key (freellmapi-...) first." -ForegroundColor Red; exit 1 }
Remove-Item Env:ANTHROPIC_API_KEY -ErrorAction SilentlyContinue   # conflicts with ANTHROPIC_AUTH_TOKEN
$env:ANTHROPIC_AUTH_TOKEN = $env:FREELLMAPI_API_KEY
if ($LiteLLM) {
    $env:ANTHROPIC_BASE_URL = "http://127.0.0.1:4000"
    $env:CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY = "1"
} else {
    $env:ANTHROPIC_BASE_URL = "http://localhost:3001"     # server root, no /v1
    $env:CLAUDE_CODE_AUTO_MODE_SERVER = "0"
}
Write-Host "Claude Code -> $env:ANTHROPIC_BASE_URL"
claude
