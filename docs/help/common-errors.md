---
description: Fix common errors running Claude Code through FreeLLMAPI and LiteLLM. Look up the message you see, from startup refusals to 401, 404, 422 and 429.
---

# Common errors

Run `.\scripts\doctor.ps1` (or `./scripts/doctor.sh`) first. It usually points at the broken hop. Items marked **(upstream)** come from FreeLLMAPI's docs; the rest are general causes.

## Claude Code won't start, or complains about credentials

| You see | Cause | Fix |
|---|---|---|
| Refuses to start, or the gateway never sees your key | `ANTHROPIC_API_KEY` is set **(upstream, and tested)** | Unset it and put the `freellmapi-...` key in `ANTHROPIC_AUTH_TOKEN`. [Why](faq.md#why-anthropic_auth_token-and-not-anthropic_api_key). |
| Auto mode "isn't eligible" notice | Anthropic's server-side review can't run on other models **(upstream)** | Set `CLAUDE_CODE_AUTO_MODE_SERVER=0`. |
| Still asks you to log in to Anthropic | `ANTHROPIC_BASE_URL` not set in *this* shell | Set it in the same terminal you run `claude` from. |

## Connection errors

| You see | Cause | Fix |
|---|---|---|
| `ECONNREFUSED` / connection refused | FreeLLMAPI (or LiteLLM) isn't running, or wrong port | Default ports: FreeLLMAPI **3001**, LiteLLM **4000**. Check `docker compose ps`. Try `127.0.0.1` instead of `localhost`. |
| Windows 11: requests hang or stop after the first word, though FreeLLMAPI is running | BBR2 network setting combined with large loopback MTU **(upstream)** | [Turn off the large loopback MTU](#windows-11-localhost-hangs-with-bbr2). |
| 404 on `/v1/v1/...` | Base URL includes `/v1` **(upstream)** | Direct to FreeLLMAPI: use the server root, `http://localhost:3001`. |
| 401 Unauthorized | Wrong or missing key | Copy the unified key from the dashboard's Keys page. Check for stray quotes or spaces. |
| 404 model not found | Model alias doesn't exist | Direct: use a Claude-style name FreeLLMAPI lists (`/v1/models`). LiteLLM: add that name to `model_list`. |

### Windows 11: localhost hangs with BBR2

Some "network optimiser" tools turn on the BBR2 congestion provider. On Windows 11 (build 26100 and similar), BBR2 together with the large loopback MTU, which is on by default, makes connections to `localhost` and `127.0.0.1` stall. This affects every program that uses localhost. In FreeLLMAPI desktop versions before 0.16.90, the dashboard can also stay black. **(upstream)**

Check your settings in PowerShell:

```powershell
Get-NetTCPSetting | Format-Table SettingName, CongestionProvider -AutoSize
netsh int ipv4 show global
netsh int ipv6 show global
```

If you see `BBR2` in the first list and `Loopback Large Mtu : enabled`, open PowerShell **as administrator** and run:

```powershell
netsh int ipv4 set global loopbacklargemtu=disabled
netsh int ipv6 set global loopbacklargemtu=disabled
```

It works at once, without a restart. The setting applies to the whole computer but only affects traffic inside it. To undo it, run the same two commands with `enabled`. See [FreeLLMAPI's troubleshooting guide](https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/troubleshooting/01-common-issues.md) for more detail.

## Provider and quota errors

| You see | Cause | Fix |
|---|---|---|
| 429 with `quota_exceeded` and `Retry-After` | All eligible keys hit a monthly cap **(upstream)** | Wait, raise the cap, or add more provider keys. |
| Frequent 429/5xx from one provider | Free tier rate limit | Add keys for other providers and set the Fallback order. Check Analytics. |
| 422 `no_vision_model` | You pasted an image and no vision model is enabled **(upstream)** | Enable a model with the Vision badge, or drop the image. |
| HTTP 400 on a document | Base64 or URL document blocks are unsupported **(upstream)** | Paste the extracted text. |
| "context length exceeded" | Backend model's window is too small for Claude Code's prompt | Pin a larger-context model: [Free models](../configuration/free-models.md). |
| Model prints code but never edits files | Weak or missing tool calling | Run the [tool-call test](../configuration/free-models.md#test-a-model-yourself); choose another model. |

## Install and startup

| You see | Cause | Fix |
|---|---|---|
| Setup code prompt on first visit | Exposed bind, or `docker run` **(upstream)** | `docker compose logs freellmapi` shows `First-run setup code: ...`. |
| Provider keys unreadable after restart | `ENCRYPTION_KEY` changed or lost **(upstream)** | Restore the original `.env`, or [rotate properly](../configuration/freellmapi.md#rotate-the-encryption-key). |
| Windows blocks or deletes the desktop installer | Unsigned build **(upstream)** | [Windows warnings](../getting-started/windows.md#windows-security-warnings), or use Docker Compose. |
| `docker compose` fails on Windows | Docker Desktop not running | Start Docker Desktop and wait until it says running. |
| `npm run dev` fails installing `better-sqlite3` | Native build tools missing | Install Node 22.13+ (FreeLLMAPI can fall back to built-in `node:sqlite`) **(upstream)**, or use Docker. |
| Port 3001 already in use | Another process | Change `PORT` in `.env` and the base URL, or stop the other process. |

## LiteLLM layer only

| You see | Fix |
|---|---|
| `litellm` not found | `pip install "litellm[proxy]"`; open a new terminal so PATH refreshes. |
| LiteLLM can't reach FreeLLMAPI | `api_base` must be `http://127.0.0.1:3001/v1` (with `/v1`), and `FREELLMAPI_API_KEY` must be set where LiteLLM runs. |
| Unsupported parameter errors | Keep `drop_params: true` under `litellm_settings`. |

Still stuck? Open a [setup problem](https://github.com/shashankpandya/claude-code-freellmapi/issues/new?template=setup_problem.yml) with doctor output, or ask in [Discussions](https://github.com/shashankpandya/claude-code-freellmapi/discussions).
