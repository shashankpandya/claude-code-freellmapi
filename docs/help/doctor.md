---
description: The doctor script checks Claude Code, FreeLLMAPI and optionally LiteLLM end to end and tells you which hop is broken.
---

# Doctor script

Run it whenever something does not work, and paste its output into any [issue](https://github.com/shashankpandya/claude-code-freellmapi/issues/new/choose).

=== "Windows (PowerShell)"

    ```powershell
    $env:FREELLMAPI_API_KEY = "freellmapi-your-unified-key"
    .\scripts\doctor.ps1
    .\scripts\doctor.ps1 -LiteLLM                      # also check LiteLLM on :4000
    .\scripts\doctor.ps1 -FreeLLMAPI http://localhost:3001 -Model claude-sonnet-4-5
    ```

=== "macOS / Linux"

    ```bash
    export FREELLMAPI_API_KEY=freellmapi-your-unified-key
    ./scripts/doctor.sh
    LITELLM=1 ./scripts/doctor.sh                      # also check LiteLLM on :4000
    ```

## What it checks

1. `claude` is installed.
2. A unified key is set, and `ANTHROPIC_API_KEY` is **not** set (it conflicts).
3. FreeLLMAPI answers on `/v1/models`.
4. A real Anthropic-format `/v1/messages` request returns a reply from FreeLLMAPI.
5. With `-LiteLLM`: LiteLLM is alive and answers `/v1/messages` too.

Each failure prints a suggested fix. For more, see [Common errors](common-errors.md).
