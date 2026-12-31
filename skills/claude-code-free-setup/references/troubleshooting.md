# Troubleshooting

Start from the first failing line of the doctor output; later failures are often consequences of it. "(upstream)" means FreeLLMAPI's docs state it; other rows are general causes.

## Reading the doctor

| First failure | Likely cause | Next step |
|---|---|---|
| `claude CLI installed` | Claude Code not installed or not on PATH | `npm install -g @anthropic-ai/claude-code`, open a new terminal |
| `unified key set` | Variable not set in this shell | Copy the `freellmapi-…` key from Keys page; set `FREELLMAPI_API_KEY` for the doctor and `ANTHROPIC_AUTH_TOKEN` for Claude Code |
| `ANTHROPIC_API_KEY not set` | `ANTHROPIC_API_KEY` is set | Unset it; the key goes in `ANTHROPIC_AUTH_TOKEN` |
| `FreeLLMAPI reachable` | Not running, wrong port, or Docker Desktop is off | Check `docker compose ps` or the `npm run dev` window; port is 3001; try `127.0.0.1` |
| `/v1/messages round trip` | 401 key, 429/503 quota, model alias issue | See below |

## Claude Code startup and auth

| You see | Cause | Fix |
|---|---|---|
| Refuses to start, or the gateway never sees your key | `ANTHROPIC_API_KEY` is set (upstream, and tested) | Unset it; use `ANTHROPIC_AUTH_TOKEN` |
| "isn't eligible" auto mode notice | Anthropic's server-side review cannot run on other models (upstream) | `CLAUDE_CODE_AUTO_MODE_SERVER=0` |
| Still asks to log in to Anthropic | Variables not set in the shell that launched `claude` | Set them in the same terminal |

## Connection and routing

| You see | Cause | Fix |
|---|---|---|
| `ECONNREFUSED` | Service not running or wrong port | FreeLLMAPI 3001 (**desktop app: 127.0.0.1:31415**), LiteLLM 4000 |
| Windows 11: requests hang or stop after the first word, though FreeLLMAPI is running | BBR2 network setting plus large loopback MTU (upstream) | See "Windows 11: localhost hangs with BBR2" below |
| 404 on `/v1/v1/...` | Base URL ends in `/v1` (upstream) | Use `http://localhost:3001` for Claude Code. (LiteLLM's `api_base` *does* include `/v1`.) |
| 401 | Wrong or stray-quoted key | Re-copy from the Keys page |
| 404 model not found | Alias not known | Direct: use a Claude-style name FreeLLMAPI lists (`/v1/models`). LiteLLM: add it to `model_list` |

### Windows 11: localhost hangs with BBR2

Some "network optimiser" tools turn on the BBR2 congestion provider. On Windows 11 (build 26100 and similar), BBR2 plus the large loopback MTU (on by default) stalls connections to `localhost` and `127.0.0.1` for every program. In FreeLLMAPI desktop versions before 0.16.90 the dashboard can also stay black (upstream).

Confirm it before changing anything:

```powershell
Get-NetTCPSetting | Format-Table SettingName, CongestionProvider -AutoSize
netsh int ipv4 show global
netsh int ipv6 show global
```

Only if the first list shows `BBR2` and the others show `Loopback Large Mtu : enabled`, have the user run this in PowerShell as administrator:

```powershell
netsh int ipv4 set global loopbacklargemtu=disabled
netsh int ipv6 set global loopbacklargemtu=disabled
```

It works at once, without a restart. Tell the user first that this is a computer-wide setting (it only affects traffic inside the computer), and that the same commands with `enabled` undo it. Details: https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/troubleshooting/01-common-issues.md

## Providers and quota

| You see | Cause | Fix |
|---|---|---|
| 429 `quota_exceeded` with `Retry-After` | Every eligible key is over its monthly cap (upstream) | Wait, raise the cap, or add more provider keys |
| Frequent 429/5xx from one provider | Free tier rate limit | Add keys for other providers and set the Fallback order; check Analytics |
| 422 `no_vision_model` | Pasted an image and no vision model is enabled (upstream) | Enable a model with the Vision badge, or drop the image |
| 400 on a document | Base64/URL document blocks unsupported (upstream) | Paste extracted text; PDFs cannot be passed |
| "context length exceeded" | Backend window too small for Claude Code's prompt | Pin a larger-context model |
| Prints code but never edits files | Weak or missing tool calling | Run the tool-call test in `references/models.md`; choose another model |

## Install and startup

| You see | Cause | Fix |
|---|---|---|
| Setup-code prompt on first visit | Exposed bind, or plain `docker run` (upstream) | `docker compose logs freellmapi` shows `First-run setup code:` |
| Provider keys unreadable after restart | `ENCRYPTION_KEY` changed or lost (upstream) | Restore the original `.env`, or rotate properly with `npm run rotate-encryption-key` |
| `docker compose` fails on Windows | Docker Desktop not running | Start it, wait until it reports running |
| Windows blocks the desktop installer | Unsigned build (upstream) | See `references/install.md`, or use Docker Compose |
| Port 3001 in use | Another process | Change `PORT` in `.env` and the base URL, or stop the other process |

If nothing here matches, ask for the doctor output and the exact error text, then check the upstream docs instead of guessing. The project issue tracker is https://github.com/shashankpandya/claude-code-freellmapi/issues (docs and setup) and https://github.com/tashfeenahmed/freellmapi/issues (FreeLLMAPI itself).
