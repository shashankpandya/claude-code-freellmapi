---
description: Run Claude Code on free LLM providers with FreeLLMAPI in about 10 minutes. Windows, macOS and Linux. Direct setup, no LiteLLM needed.
---

# Quickstart (about 10 minutes)

```text
Claude Code --(Anthropic API)--> FreeLLMAPI :3001 --> free providers (Google, Groq, OpenRouter, ...)
```

FreeLLMAPI speaks Anthropic's `/v1/messages` format itself, so Claude Code connects **directly**. LiteLLM is optional ([when to add it](../configuration/litellm.md)).

!!! info "Verified against upstream"
    Commands on this page come from the [FreeLLMAPI docs](https://github.com/tashfeenahmed/freellmapi) (checked 2026-12-22). If upstream changes, trust upstream.

## 1. Install prerequisites

Docker (easiest), or Node.js 20.18+ to run from source, plus Claude Code: `npm install -g @anthropic-ai/claude-code`. Details: [Prerequisites](prerequisites.md).

## 2. Install and start FreeLLMAPI

=== "macOS / Linux (Docker)"

    ```bash
    curl -fsSL https://freellmapi.co/install.sh | bash
    ```

    Sets up `~/freellmapi`, generates an encryption key and starts the container. Safe to re-run to update.

=== "Windows (Docker Compose)"

    ```powershell
    git clone https://github.com/tashfeenahmed/freellmapi.git
    cd freellmapi

    $Bytes = New-Object Byte[] 32
    [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($Bytes)
    $ENCRYPTION_KEY = -join ($Bytes | ForEach-Object { "{0:x2}" -f $_ })
    "ENCRYPTION_KEY=$ENCRYPTION_KEY`nPORT=3001" | Out-File -Encoding utf8 .env
    docker compose up -d
    ```

=== "From source (any OS)"

    Needs Node.js 20.18+.

    ```bash
    git clone https://github.com/tashfeenahmed/freellmapi.git
    cd freellmapi
    npm install
    ENCRYPTION_KEY="$(node -e 'console.log(require("crypto").randomBytes(32).toString("hex"))')"
    printf "ENCRYPTION_KEY=%s\nPORT=3001\n" "$ENCRYPTION_KEY" > .env
    npm run dev          # server :3001, dashboard :5173
    ```

    On Windows PowerShell, see [Windows setup](windows.md#from-source) for the `.env` line.

Open **http://localhost:3001** (**http://localhost:5173** if you used `npm run dev`).

## 3. Add a provider key and copy your unified key

1. In the dashboard, open **Keys** and add at least one free provider key (Google AI Studio, Groq, OpenRouter, ...). Where to get free keys: [Free models](../configuration/free-models.md).
2. Copy your **unified API key** (starts with `freellmapi-`) from the top of the Keys page.

## 4. Point Claude Code at it

=== "Windows (PowerShell)"

    ```powershell
    $env:ANTHROPIC_BASE_URL = "http://localhost:3001"
    $env:ANTHROPIC_AUTH_TOKEN = "freellmapi-your-unified-key"
    $env:CLAUDE_CODE_AUTO_MODE_SERVER = "0"
    claude
    ```

=== "macOS / Linux"

    ```bash
    export ANTHROPIC_BASE_URL=http://localhost:3001
    export ANTHROPIC_AUTH_TOKEN=freellmapi-your-unified-key
    export CLAUDE_CODE_AUTO_MODE_SERVER=0
    claude
    ```

!!! warning "Three details that trip people up"
    - Your FreeLLMAPI API key goes in `ANTHROPIC_AUTH_TOKEN`, **not** `ANTHROPIC_API_KEY`. They are not interchangeable: [why](../help/faq.md#why-anthropic_auth_token-and-not-anthropic_api_key).
    - The base URL is the server root, with **no `/v1`**.
    - `CLAUDE_CODE_AUTO_MODE_SERVER=0` keeps Claude Code's auto mode working behind a non-Anthropic backend.

Prefer a one-liner? `npx freellmapi launch` runs Claude Code with the credentials injected for that process only. See [Claude Code configuration](../configuration/claude-code.md).

## 5. Check it works

=== "Windows (PowerShell)"

    ```powershell
    $env:FREELLMAPI_API_KEY = "freellmapi-your-unified-key"
    .\scripts\doctor.ps1
    ```

=== "macOS / Linux"

    ```bash
    export FREELLMAPI_API_KEY=freellmapi-your-unified-key
    ./scripts/doctor.sh
    ```

Then try the [validation prompts](../operate/validation.md). Something failed? See [Common errors](../help/common-errors.md).
