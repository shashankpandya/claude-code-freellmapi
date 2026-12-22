---
description: Optional LiteLLM layer in front of FreeLLMAPI for Claude Code. When to use it, a working config, and how to run it.
---

# LiteLLM (optional)

**You do not need LiteLLM.** FreeLLMAPI serves Anthropic's `/v1/messages` directly, so the [direct setup](../getting-started/quickstart.md) has fewer moving parts. LiteLLM was the original bridge for this project and is still a valid choice.

## When it is worth adding

- You already run LiteLLM for other tools.
- You want its budgets, logging, retries or load balancing across several gateways.
- You want to define Claude-name aliases in one YAML file instead of the FreeLLMAPI dashboard.

## Setup

```bash
pip install "litellm[proxy]"
```

Use the example [`examples/litellm-config.yaml`](https://github.com/shashankpandya/claude-code-freellmapi/blob/main/examples/litellm-config.yaml):

```yaml
model_list:
  - model_name: claude-sonnet-4-0            # what Claude Code asks for
    litellm_params:
      model: openai/auto                     # "openai/" = speak OpenAI API; "auto" = FreeLLMAPI picks
      api_base: http://127.0.0.1:3001/v1     # FreeLLMAPI, WITH /v1 here
      api_key: os.environ/FREELLMAPI_API_KEY # your freellmapi-... unified key

litellm_settings:
  drop_params: true                          # drop Anthropic-only params OpenAI-style backends reject
```

Run it:

=== "Windows (PowerShell)"

    ```powershell
    $env:FREELLMAPI_API_KEY = "freellmapi-your-unified-key"
    .\examples\start-litellm.ps1
    .\examples\start-claude.ps1 -LiteLLM
    ```

=== "macOS / Linux"

    ```bash
    export FREELLMAPI_API_KEY=freellmapi-your-unified-key
    ./examples/start-litellm.sh
    LITELLM=1 ./examples/start-claude.sh
    ```

Verify with `.\scripts\doctor.ps1 -LiteLLM` (or `LITELLM=1 ./scripts/doctor.sh`).

## Notes

- `api_base` for LiteLLM **includes** `/v1`. Claude Code's base URL for FreeLLMAPI direct does **not**.
- To pin a specific backend model, replace `auto` with a model id listed in the FreeLLMAPI dashboard.
- LiteLLM's own options are documented at [docs.litellm.ai](https://docs.litellm.ai/). This page covers only the parts needed here.
- This LiteLLM path was tested on Windows with the aliases `claude-opus-4-8`, `claude-sonnet-4-0` and `claude-3-5-haiku` (see the [showcase](../showcase.md)). Claude Code may ask for other Claude model names as it updates; add matching `model_name` entries when the doctor or Claude Code reports an unknown model.
