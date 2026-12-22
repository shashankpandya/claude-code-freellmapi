# Start FreeLLMAPI (dashboard + API on http://localhost:3001).
# First time? Install it first: see docs "Quickstart" (Docker one-liner, Docker Compose, or from source).
# Set FREELLMAPI_DIR if you cloned it somewhere other than ~\freellmapi.
$dir = if ($env:FREELLMAPI_DIR) { $env:FREELLMAPI_DIR } else { Join-Path $HOME "freellmapi" }
if (-not (Test-Path $dir)) {
    Write-Host "FreeLLMAPI not found at $dir" -ForegroundColor Red
    Write-Host "Install: git clone https://github.com/tashfeenahmed/freellmapi.git $dir  (then follow the Quickstart)"
    Write-Host "Or set `$env:FREELLMAPI_DIR to where you installed it."
    exit 1
}
Set-Location $dir
if ((Get-Command docker -ErrorAction SilentlyContinue) -and (Test-Path "docker-compose.yml")) {
    Write-Host "Starting with Docker Compose..."
    docker compose up -d
    Write-Host "Dashboard + API: http://localhost:3001   Logs: docker compose logs -f freellmapi"
} else {
    Write-Host "Docker not available; starting from source (needs Node.js 20.18+ and a .env with ENCRYPTION_KEY)..."
    npm run dev
}
