---
description: Ready-to-copy example scripts and config for running Claude Code on FreeLLMAPI, with and without LiteLLM.
---

# Examples

All files are in [`examples/`](https://github.com/shashankpandya/claude-code-freellmapi/tree/main/examples).

| File | Purpose |
|---|---|
| `start-freellmapi.ps1` / `.sh` | Start FreeLLMAPI (Docker Compose, or `npm run dev` if no Docker). Set `FREELLMAPI_DIR` if not in `~/freellmapi`. |
| `start-claude.ps1` / `.sh` | Launch Claude Code against FreeLLMAPI directly. `-LiteLLM` / `LITELLM=1` points it at LiteLLM instead. |
| `start-litellm.ps1` / `.sh` | Optional LiteLLM proxy on :4000. |
| `litellm-config.yaml` | Optional LiteLLM model aliases pointing at FreeLLMAPI. |
| `combined-startup.ps1` | Windows: start everything, run the doctor, launch Claude Code. |
| `test-prompts.ps1` | Run sample prompts non-interactively with `claude -p`. |
| `sample-prompts.md`, `expected-output.md` | Prompts worth trying, and what good looks like. |

## Direct, in four lines

```powershell
$env:FREELLMAPI_API_KEY = "freellmapi-your-unified-key"
.\examples\start-freellmapi.ps1
.\scripts\doctor.ps1
.\examples\start-claude.ps1
```

## With LiteLLM

```powershell
$env:FREELLMAPI_API_KEY = "freellmapi-your-unified-key"
.\examples\combined-startup.ps1 -LiteLLM
```
