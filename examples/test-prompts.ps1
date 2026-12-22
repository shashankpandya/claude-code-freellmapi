# Sends each sample prompt through Claude Code in non-interactive mode (claude -p) and reports pass/fail.
# Run after start-claude env is set, e.g.:  . .\examples\start-claude.ps1  (or set the env vars yourself)
$prompts = @(
    "Reply with exactly: pong",
    "Explain React hooks in 3 bullet points.",
    "Write a small Python Fibonacci function with a docstring.",
    "Create a responsive navbar component in React."
)
$fail = 0
foreach ($p in $prompts) {
    Write-Host "`n> $p" -ForegroundColor Cyan
    $out = claude -p $p 2>&1 | Out-String
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($out)) { Write-Host "[FAIL]" -ForegroundColor Red; $fail++ }
    else { Write-Host ($out.Trim() | Select-Object -First 1); Write-Host "[ OK ] ($($out.Length) chars)" -ForegroundColor Green }
}
if ($fail) { Write-Host "`n$fail prompt(s) failed. Run .\scripts\doctor.ps1" -ForegroundColor Red; exit 1 }
