---
description: Configure Claude Code to use FreeLLMAPI. Environment variables, npx setup-claude and launch, auto mode, and known limitations like images and PDFs.
---

# Claude Code configuration

!!! info "Verified against upstream"
    Checked against upstream's [agent clients guide](https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/clients/01-agent-clients.md) and [REST API doc](https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/api/01-rest-api.md), 2026-12-22.

## Environment variables (direct)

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
    export ANTHROPIC_AUTH_TOKEN=freellmapi-your-unified-key   # NOT ANTHROPIC_API_KEY
    export CLAUDE_CODE_AUTO_MODE_SERVER=0
    claude
    ```

| Variable | Why |
|---|---|
| `ANTHROPIC_BASE_URL` | The FreeLLMAPI **server root**. No `/v1`: Claude Code appends the Anthropic path itself. For the desktop app use `http://127.0.0.1:31415`. |
| `ANTHROPIC_AUTH_TOKEN` | Your FreeLLMAPI API key (the unified `freellmapi-…` key), sent as a Bearer token to the gateway. |
| `ANTHROPIC_API_KEY` | **Do not set.** Claude Code treats it as a first-party Anthropic credential. It conflicts, and in our test a logged-in user's own Anthropic token was sent instead of the gateway key. [Details](../help/faq.md#why-anthropic_auth_token-and-not-anthropic_api_key) |
| `CLAUDE_CODE_AUTO_MODE_SERVER` | `0` makes Claude Code use its own classifier requests (served by the free pool) so auto mode works. Without it you may see an "isn't eligible" notice. Upstream notes Anthropic documents this variable as temporary. |

## Let the CLI do it

```bash
npx freellmapi launch                                   # run Claude Code; credentials only in that process
npx freellmapi launch -p "fix the failing tests"        # extra args pass through to claude
npx freellmapi setup-claude --url http://localhost:3001 --dry-run   # preview what it would write
npx freellmapi setup-claude --url http://localhost:3001             # write Claude Code settings
```

`setup-claude` merges into your existing configuration and makes a timestamped backup first. `--api-key` (or `FREELLMAPI_API_KEY`) supplies the unified key. Other flags: `--profile`, `--model`, `--dry-run`. Upstream does not document an undo, so use the backup it creates.

## Via LiteLLM instead

If you run [LiteLLM](litellm.md), point Claude Code at it:

```powershell
$env:ANTHROPIC_BASE_URL = "http://127.0.0.1:4000"
$env:ANTHROPIC_AUTH_TOKEN = "freellmapi-your-unified-key"   # any value works unless LiteLLM has a master_key
$env:CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY = "1"
claude
```

## Known limitations

- **Images:** paste with Alt+V (Windows/WSL) or Ctrl+V (macOS/Linux). They route only to models with the **Vision** badge; with none enabled the request fails with `422 no_vision_model`.
- **PDFs** cannot be passed to the model; send the extracted text.
- `safeguards` and `anthropic-beta` request fields are accepted but not forwarded upstream.
- Base64 or URL document blocks return HTTP 400.
- A free pool model answers, not Claude. Quality and tool-calling reliability vary by model: see [Free models](free-models.md).
- Upstream does not document how Anthropic-specific features such as extended thinking or prompt caching are handled. Treat them as unsupported until you test them.
