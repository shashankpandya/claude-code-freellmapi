---
description: The doctor script checks Claude Code, LiteLLM and FreeLLMAPI end to end and tells you which hop is broken.
---

# Doctor script

Run it whenever something does not work, and paste its output into any [issue](https://github.com/shashankpandya/claude-code-freellmapi/issues/new/choose).

=== "Windows (PowerShell)"

    ```powershell
    .\scripts\doctor.ps1
    # custom ports or model
    .\scripts\doctor.ps1 -FreeLLMAPI http://localhost:8082 -LiteLLM http://localhost:4000 -Model claude-sonnet-4-0
    ```

=== "macOS / Linux"

    ```bash
    ./scripts/doctor.sh http://localhost:8082 http://localhost:4000 claude-sonnet-4-0
    ```

## What it checks

1. `claude` and `litellm` are installed.
2. FreeLLMAPI answers on `/v1/models`.
3. LiteLLM is alive and lists your model name.
4. A real Anthropic-format `/v1/messages` request returns a reply through the whole chain.

If `ANTHROPIC_AUTH_TOKEN` is set, it is sent as the bearer token. Each failure prints a suggested fix; see [Common errors](common-errors.md) for more.
