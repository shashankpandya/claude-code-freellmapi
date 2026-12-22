<#
.SYNOPSIS  Checks Claude Code -> FreeLLMAPI (-> optional LiteLLM) and says which hop is broken.
.EXAMPLE   .\scripts\doctor.ps1
.EXAMPLE   .\scripts\doctor.ps1 -LiteLLM       # also check the LiteLLM layer on :4000
#>
param(
  [string]$FreeLLMAPI = "http://localhost:3001",
  [switch]$LiteLLM,
  [string]$LiteLLMUrl = "http://localhost:4000",
  [string]$Model      = "claude-sonnet-4-5",
  [string]$Key        = $(if ($env:FREELLMAPI_API_KEY) { $env:FREELLMAPI_API_KEY } else { $env:ANTHROPIC_AUTH_TOKEN })
)
$fail = 0
function Check($name, [scriptblock]$test, $hint) {
  try { $r = & $test; Write-Host "[ OK ] $name $r" -ForegroundColor Green }
  catch { Write-Host "[FAIL] $name - $($_.Exception.Message)" -ForegroundColor Red; Write-Host "       Fix: $hint" -ForegroundColor Yellow; $script:fail++ }
}
$h = @{ "anthropic-version" = "2023-06-01" }; if ($Key) { $h["Authorization"] = "Bearer $Key" }
function Messages($base, $model) {
  $body = @{ model = $model; max_tokens = 16; messages = @(@{ role = "user"; content = "Reply with: pong" }) } | ConvertTo-Json -Depth 5
  $r = Invoke-RestMethod "$base/v1/messages" -Method Post -Headers $h -ContentType "application/json" -Body $body -TimeoutSec 90
  "-> " + (($r.content | Where-Object type -eq text | Select-Object -First 1).text -replace "\s+", " ")
}

Check "claude CLI installed" { (Get-Command claude -ErrorAction Stop).Source } "npm install -g @anthropic-ai/claude-code"
Check "unified key set (FREELLMAPI_API_KEY or ANTHROPIC_AUTH_TOKEN)" { if (-not $Key) { throw "not set" } else { "(freellmapi-...)" } } "Copy it from the FreeLLMAPI dashboard, Keys page"
Check "ANTHROPIC_API_KEY not set" { if ($env:ANTHROPIC_API_KEY) { throw "set; Claude Code treats it as a conflicting credential" } } "Remove-Item Env:ANTHROPIC_API_KEY"
Check "FreeLLMAPI reachable ($FreeLLMAPI)" { Invoke-WebRequest "$FreeLLMAPI/v1/models" -Headers $h -UseBasicParsing -TimeoutSec 5 | Out-Null } "Start FreeLLMAPI and open $FreeLLMAPI. Default port is 3001"
Check "FreeLLMAPI /v1/messages round trip (model '$Model')" { Messages $FreeLLMAPI $Model } "401: wrong key. 429/503: provider quota (add more provider keys). See docs: Common errors"
if ($LiteLLM) {
  Check "LiteLLM reachable ($LiteLLMUrl)" { Invoke-WebRequest "$LiteLLMUrl/health/liveliness" -UseBasicParsing -TimeoutSec 5 | Out-Null } "Start LiteLLM: examples/start-litellm.ps1"
  Check "LiteLLM /v1/messages round trip" { Messages $LiteLLMUrl "claude-sonnet-4-0" } "Check model_name in litellm-config.yaml and that FREELLMAPI_API_KEY is set for LiteLLM"
}
if ($fail) { Write-Host "`n$fail check(s) failed." -ForegroundColor Red; exit 1 }
Write-Host "`nAll good. Direct: `$env:ANTHROPIC_BASE_URL='$FreeLLMAPI'; claude" -ForegroundColor Cyan
