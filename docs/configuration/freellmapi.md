---
description: Install, configure and operate FreeLLMAPI for Claude Code. Install options, provider keys, the unified key, model aliases, environment variables and key rotation.
---

# FreeLLMAPI

FreeLLMAPI ([upstream repo](https://github.com/tashfeenahmed/freellmapi)) is a local gateway that stacks the free tiers of many LLM providers behind one endpoint, with routing and automatic failover. It serves OpenAI-style `/v1/chat/completions` **and** Anthropic-style `/v1/messages`.

!!! info "Verified against upstream"
    Everything here was checked against upstream's [install guide](https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/install/01-install.md), [CLI README](https://github.com/tashfeenahmed/freellmapi/blob/main/cli/README.md) and [REST API doc](https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/api/01-rest-api.md) on 2026-12-22. For anything not covered here, upstream is the source of truth.

## Install options {#install-options}

| Method | Command / link | Needs |
|---|---|---|
| Docker one-liner (macOS/Linux, or Windows via WSL) | `curl -fsSL https://freellmapi.co/install.sh \| bash` | Docker |
| Docker Compose | see [Quickstart](../getting-started/quickstart.md) | Docker, Git |
| From source | `npm install` then `npm run dev` | Node.js 20.18+ |
| Desktop app | [Releases](https://github.com/tashfeenahmed/freellmapi/releases/latest), Microsoft Store on Windows | none |

Default port is **3001**. Docker and production builds serve the dashboard on the same port. `npm run dev` serves it on **5173**. The **desktop app** listens on **`127.0.0.1:31415`** instead; open its dashboard from the tray icon, and use that address wherever these docs say `localhost:3001`.

## First run

- With Docker Compose the port is bound to `127.0.0.1`, and a browser on the same machine creates the first account without a code.
- If you expose it (`HOST_BIND=0.0.0.0`), use plain `docker run`, or sit behind a proxy, a one-time **setup code** is printed in the log: `docker compose logs freellmapi`.

## Provider keys and the unified key

In the dashboard **Keys** page:

1. Add free provider keys. Then order them on the **Fallback** page.
2. Copy the **unified API key** at the top (`freellmapi-...`). This is the only key your apps and Claude Code ever see. Provider keys are stored encrypted (AES-256-GCM).

From the CLI (Node.js 20.18+, `npx`, no install):

```bash
export FREELLMAPI_URL=http://localhost:3001
export FREELLMAPI_DASHBOARD_TOKEN='<dashboard-session-token>'

npx freellmapi keys add groq                  # hidden prompt
npx freellmapi keys list
npx freellmapi keys test groq
npx freellmapi keys remove groq --id 7
```

!!! note
    `keys` commands need the **dashboard session token** (what the dashboard stores after sign-in), not the unified key. Upstream documents this in the [CLI README](https://github.com/tashfeenahmed/freellmapi/blob/main/cli/README.md).

## Model aliases for Claude Code {#model-aliases}

Claude model names are **routing aliases**, not Claude. FreeLLMAPI maps four families (default, opus, sonnet, haiku) on the dashboard's **Keys → Anthropic** tab. Each can route to `auto` or to a model you pin. With defaults, a free-pool model answers. See [Model routing](model-routing.md).

## Useful environment variables

Set in `.env` (or the container environment). The full list is in upstream's install guide.

| Variable | Meaning |
|---|---|
| `ENCRYPTION_KEY` | Required. 64 hex characters. Encrypts stored provider keys. Changing it breaks decryption; rotate it properly (below). |
| `PORT` | Server port, default 3001. |
| `HOST_BIND` | Bind address for Docker, default `127.0.0.1`. `0.0.0.0` exposes it to your LAN. Only on a trusted network. |
| `PROXY_URL` | Outbound proxy for provider calls. |
| `FREEAPI_DB_PATH` | SQLite database location. |

## Rotate the encryption key

```bash
NEW_KEY="$(node -e 'console.log(require("crypto").randomBytes(32).toString("hex"))')"
cd server
ENCRYPTION_KEY=<old key> npm run rotate-encryption-key -- --new-key "$NEW_KEY" --dry-run   # preview
ENCRYPTION_KEY=<old key> npm run rotate-encryption-key -- --new-key "$NEW_KEY"             # for real
```

Docker: `docker compose run --rm freellmapi node server/dist/scripts/rotate-encryption-key.js --new-key "$NEW_KEY"`. Then put the new value in `.env`.

## Day-to-day

```bash
docker compose up -d                  # start
docker compose logs -f freellmapi     # logs
docker compose stop freellmapi        # stop
docker compose down -v                # uninstall AND delete data (-v drops the data volume)
```

Update: re-run the one-liner, or `docker pull ghcr.io/tashfeenahmed/freellmapi:latest` and restart.
