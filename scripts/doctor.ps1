<#
.SYNOPSIS  Checks the Claude Code -> LiteLLM -> FreeLLMAPI chain and says which hop is broken.
.EXAMPLE   .\scripts\doctor.ps1
.EXAMPLE   .\scripts\doctor.ps1 -FreeLLMAPI http://localhost:8082 -LiteLLM http://localhost:4000 -Model claude-sonnet-4-0
#>
param(
  [string]$FreeLLMAPI = "http://localhost:8082",
  [string]$LiteLLM    = "http://localhost:4000",
  [string]$Model      = "claude-sonnet-4-0",
  [string]$Key        = $env:ANTHROPIC_AUTH_TOKEN
)
$fail = 0
function Check($name, [scriptblock]$test, $hint) {
  try { $r = & $test; Write-Host "[ OK ] $name $r" -ForegroundColor Green }
  catch { Write-Host "[FAIL] $name - $($_.Exception.Message)" -ForegroundColor Red; Write-Host "       Fix: $hint" -ForegroundColor Yellow; $script:fail++ }
}
$h = @{}; if ($Key) { $h["Authorization"] = "Bearer $Key" }

Check "claude CLI installed" { (Get-Command claude -ErrorAction Stop).Source } "npm install -g @anthropic-ai/claude-code"
Check "litellm installed"    { (Get-Command litellm -ErrorAction Stop).Source } "pip install 'litellm[proxy]'"
Check "FreeLLMAPI reachable ($FreeLLMAPI)" { Invoke-WebRequest "$FreeLLMAPI/v1/models" -UseBasicParsing -TimeoutSec 5 | Out-Null } "Start FreeLLMAPI (examples/start-freellmapi.ps1) and confirm the port"
Check "LiteLLM reachable ($LiteLLM)"       { Invoke-WebRequest "$LiteLLM/health/liveliness" -UseBasicParsing -TimeoutSec 5 | Out-Null } "Start LiteLLM (examples/start-litellm.ps1)"
Check "LiteLLM lists model '$Model'" {
  $m = (Invoke-RestMethod "$LiteLLM/v1/models" -Headers $h -TimeoutSec 5).data.id
  if ($m -notcontains $Model) { throw "available: $($m -join ', ')" }
} "Add the model to model_list in litellm-config.yaml"
Check "Anthropic-format /v1/messages round trip" {
  $body = @{ model = $Model; max_tokens = 16; messages = @(@{ role = "user"; content = "Reply with: pong" }) } | ConvertTo-Json -Depth 5
  $r = Invoke-RestMethod "$LiteLLM/v1/messages" -Method Post -Headers ($h + @{ "anthropic-version" = "2023-06-01" }) -ContentType "application/json" -Body $body -TimeoutSec 60
  "-> " + ($r.content[0].text -replace "\s+", " ")
} "See TROUBLESHOOTING.md (401 = wrong key, 404 = model name mismatch, 5xx = FreeLLMAPI provider pool)"

if ($fail) { Write-Host "`n$fail check(s) failed." -ForegroundColor Red; exit 1 }
Write-Host "`nAll good. Run: `$env:ANTHROPIC_BASE_URL='$LiteLLM'; claude" -ForegroundColor Cyan
