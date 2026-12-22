# OPTIONAL: start the LiteLLM proxy on :4000 in front of FreeLLMAPI. Not needed for the direct path.
# Requires: pip install "litellm[proxy]"  and  $env:FREELLMAPI_API_KEY = "freellmapi-..."
if (-not $env:FREELLMAPI_API_KEY) { Write-Host "Set `$env:FREELLMAPI_API_KEY to your unified key first." -ForegroundColor Red; exit 1 }
$config = if (Test-Path "litellm-config.yaml") { "litellm-config.yaml" } else { "examples/litellm-config.yaml" }
Write-Host "LiteLLM config: $config  ->  http://localhost:4000"
litellm --config $config --port 4000
