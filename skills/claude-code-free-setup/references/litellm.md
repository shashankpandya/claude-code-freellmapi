# Optional: LiteLLM in front of FreeLLMAPI

LiteLLM is not needed, because FreeLLMAPI already speaks Anthropic's API. Suggest it only when the user already uses LiteLLM, or wants its budgets, logging, retries or a single YAML file of aliases.

```text
Claude Code --> LiteLLM :4000 --> FreeLLMAPI :3001
```

```bash
pip install "litellm[proxy]"
```

`litellm-config.yaml`:

```yaml
model_list:
  - model_name: claude-sonnet-4-0            # what Claude Code asks for
    litellm_params:
      model: openai/auto                     # "openai/" = OpenAI API; "auto" = FreeLLMAPI picks
      api_base: http://127.0.0.1:3001/v1     # WITH /v1 here
      api_key: os.environ/FREELLMAPI_API_KEY # the freellmapi-... unified key
litellm_settings:
  drop_params: true
```

Add one `model_name` per Claude alias Claude Code requests (for example `claude-opus-4-8`, `claude-sonnet-4-0`, `claude-3-5-haiku` were used in testing). Start it with `litellm --config litellm-config.yaml --port 4000`, with `FREELLMAPI_API_KEY` set in that shell.

Then point Claude Code at LiteLLM:

```powershell
$env:ANTHROPIC_BASE_URL = "http://127.0.0.1:4000"
$env:ANTHROPIC_AUTH_TOKEN = "freellmapi-your-key"   # any value works unless LiteLLM has a master_key
$env:CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY = "1"
```

Common problems: `api_base` must include `/v1` while Claude Code's base URL for FreeLLMAPI must not; `FREELLMAPI_API_KEY` must be set where LiteLLM runs; keep `drop_params: true`. Whether `openai/auto` works in every LiteLLM version is not confirmed, so if it fails, pin a model id from the FreeLLMAPI dashboard instead. Check with the doctor (`-LiteLLM` / `LITELLM=1`).
