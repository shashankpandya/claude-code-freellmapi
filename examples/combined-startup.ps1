# Start FreeLLMAPI, (optionally LiteLLM), then Claude Code, each in its own window.
#   .\examples\combined-startup.ps1             direct (recommended)
#   .\examples\combined-startup.ps1 -LiteLLM    with the LiteLLM layer
param([switch]$LiteLLM)
if (-not $env:FREELLMAPI_API_KEY) { Write-Host "Set `$env:FREELLMAPI_API_KEY to your unified key first." -ForegroundColor Red; exit 1 }
$ps = if (Get-Command pwsh -ErrorAction SilentlyContinue) { "pwsh" } else { "powershell" }
$here = Split-Path $PSScriptRoot -Parent

Write-Host "[1] Starting FreeLLMAPI (http://localhost:3001)..." -ForegroundColor Yellow
Start-Process $ps -ArgumentList "-NoExit","-File","$here\examples\start-freellmapi.ps1"
Start-Sleep -Seconds 8

if ($LiteLLM) {
    Write-Host "[2] Starting LiteLLM (http://localhost:4000)..." -ForegroundColor Yellow
    Start-Process $ps -ArgumentList "-NoExit","-File","$here\examples\start-litellm.ps1"
    Start-Sleep -Seconds 8
}

Write-Host "[3] Checking the chain..." -ForegroundColor Yellow
& "$here\scripts\doctor.ps1" $(if ($LiteLLM) { "-LiteLLM" })

Write-Host "[4] Launching Claude Code..." -ForegroundColor Yellow
$cargs = @("-NoExit","-File","$here\examples\start-claude.ps1") + $(if ($LiteLLM) { "-LiteLLM" })
Start-Process $ps -ArgumentList $cargs
