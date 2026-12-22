---
description: Run Claude Code on free LLM providers in about 10 minutes using LiteLLM and FreeLLMAPI. Windows, macOS and Linux.
---

# Quickstart (about 10 minutes)

```text
Claude Code --(Anthropic API)--> LiteLLM :4000 --(OpenAI API)--> FreeLLMAPI :8082 --> providers
```

## 1. Install the three tools

=== "Windows (PowerShell)"

    ```powershell
    npm install -g @anthropic-ai/claude-code freellmapi
    pip install "litellm[proxy]"
    ```

=== "macOS / Linux"

    ```bash
    npm install -g @anthropic-ai/claude-code freellmapi
    pip install "litellm[proxy]"
    ```

Need Node.js 18+, Python 3.9+ and Git first? See [Prerequisites](prerequisites.md).

## 2. Get the example files

```bash
git clone https://github.com/shashankpandya/claude-code-freellmapi.git
cd claude-code-freellmapi
```

## 3. Configure FreeLLMAPI and set your key

Add your provider keys to `.fcc_env` as described in [FreeLLMAPI configuration](../configuration/freellmapi.md), then expose the key LiteLLM will send:

=== "Windows (PowerShell)"

    ```powershell
    $env:FREELLMAPI_API_KEY = "your-key"
    ```

=== "macOS / Linux"

    ```bash
    export FREELLMAPI_API_KEY="your-key"
    ```

## 4. Start the services (three terminals)

=== "Windows (PowerShell)"

    ```powershell
    .\examples\start-freellmapi.ps1
    .\examples\start-litellm.ps1
    .\examples\start-claude.ps1
    ```
    Or all at once: `.\examples\combined-startup.ps1`

=== "macOS / Linux"

    ```bash
    ./examples/start-freellmapi.sh
    ./examples/start-litellm.sh
    ./examples/start-claude.sh
    ```

## 5. Check it works

Run the doctor. It tests each hop and tells you what to fix:

=== "Windows (PowerShell)"

    ```powershell
    .\scripts\doctor.ps1
    ```

=== "macOS / Linux"

    ```bash
    ./scripts/doctor.sh
    ```

Then try the [validation prompts](../operate/validation.md).

!!! tip "Something failed?"
    Look your error up in [Common errors](../help/common-errors.md) or the [troubleshooting guide](../help/troubleshooting.md).
