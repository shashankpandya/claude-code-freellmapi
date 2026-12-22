---
name: claude-code-free-setup
description: Set up, verify and troubleshoot Claude Code running on free LLM providers through FreeLLMAPI (optionally with LiteLLM). Use this whenever the user wants to run Claude Code without a paid Anthropic key, mentions FreeLLMAPI, a "freellmapi-" key, ANTHROPIC_BASE_URL or ANTHROPIC_AUTH_TOKEN with a local gateway, free or cheap models for Claude Code, a LiteLLM proxy for Claude Code, or hits errors like 401, 404 /v1/v1, 429 quota_exceeded, "no_vision_model", Claude Code refusing to start with a custom base URL, or a model that prints code but never edits files. Use it even if they do not name the tools, e.g. "how do I use Claude Code for free" or "Claude Code with Groq/OpenRouter/Gemini keys".
---

# Claude Code on free LLMs (FreeLLMAPI)

Claude Code speaks Anthropic's API. FreeLLMAPI stacks the free tiers of many providers behind one local endpoint and speaks Anthropic's `/v1/messages` format itself, so Claude Code connects to it **directly**. LiteLLM is optional, not required.

```text
Claude Code --(Anthropic API)--> FreeLLMAPI :3001 --> free providers (Google, Groq, OpenRouter, ...)
```

Upstream project: https://github.com/tashfeenahmed/freellmapi. Full guide and docs site: https://shashankpandya.github.io/claude-code-freellmapi/. This skill was written against upstream docs checked on 2026-12-22.

## Facts people get wrong

Get these right before anything else. Each one comes from upstream's docs or a test, and each causes a very common failure.

| Topic | Correct | Why it matters |
|---|---|---|
| Install | Docker one-liner, Docker Compose, from source (Node 20.18+), or desktop app. See `references/install.md` | There is no `fcc-server` command and no port 8082. If a guide says so, it describes a different project. |
| Address | Docker, Compose and from-source installs: **`http://localhost:3001`** (dashboard on 5173 only with `npm run dev`). The **desktop app** is different: **`http://127.0.0.1:31415`** | A wrong address is the top "connection refused" cause. Use the address that matches the install method everywhere (base URL, dashboard, doctor). |
| The key | One unified key, `freellmapi-…`, copied from the dashboard **Keys** page | Provider keys stay inside FreeLLMAPI. Claude Code only ever sees the unified key. |
| Where the key goes | `ANTHROPIC_AUTH_TOKEN` | Not `ANTHROPIC_API_KEY`: Claude Code treats that as a first-party Anthropic credential. In a test with a logged-in user, it sent their real Anthropic token instead of the gateway key. |
| Base URL | `http://localhost:3001` (server root, **no `/v1`**) | Claude Code appends the path itself; `/v1` gives 404 on `/v1/v1/...`. |
| Auto mode | `CLAUDE_CODE_AUTO_MODE_SERVER=0` | Keeps Claude Code's auto mode working with a non-Anthropic backend. |
| Model names | `claude-*` names are routing aliases | A free-pool model answers, not Claude. Pin models on the dashboard's Keys → Anthropic tab. |

The three variables, which are the heart of the setup (swap in `http://127.0.0.1:31415` if they use the desktop app):

```bash
export ANTHROPIC_BASE_URL=http://localhost:3001
export ANTHROPIC_AUTH_TOKEN=freellmapi-your-key
export CLAUDE_CODE_AUTO_MODE_SERVER=0
```
```powershell
$env:ANTHROPIC_BASE_URL = "http://localhost:3001"
$env:ANTHROPIC_AUTH_TOKEN = "freellmapi-your-key"
$env:CLAUDE_CODE_AUTO_MODE_SERVER = "0"
```

## Workflow

0. **Claude Code itself.** If `claude --version` fails, they need Claude Code first. Point them to the official install instructions (https://docs.claude.com/en/docs/claude-code); `npm install -g @anthropic-ai/claude-code` also works when Node.js is installed. Do not invent other install commands.
1. **Find out where they are.** You need the OS, whether Docker or Node.js is available, what is already running, and the exact error or doctor output. Ask only for what you cannot see yourself. If you have shell access, look first (`claude --version`, whether port 3001 answers); if not, ask them to run commands and paste the output.
2. **Route to the right reference:**
   - Not installed yet, or choosing an install method: `references/install.md`
   - Something fails or behaves oddly: `references/troubleshooting.md`
   - Output quality, tool calling, context size or quota: `references/models.md`
   - They want LiteLLM in front, or already use it: `references/litellm.md`
3. **Verify, then stop.** Run the doctor (below), then have them try one prompt that makes Claude Code edit a file. Plain chat working does not prove tool calling works.

## The doctor script

The scripts live in this skill's `scripts/` folder and in the repo at https://github.com/shashankpandya/claude-code-freellmapi/tree/main/scripts. A user without a checkout can download one from there; tell them to read it before running it. For the desktop app, pass the address: `.\scripts\doctor.ps1 -FreeLLMAPI http://127.0.0.1:31415` or `./scripts/doctor.sh http://127.0.0.1:31415`.

`scripts/doctor.ps1` (Windows) and `scripts/doctor.sh` (macOS/Linux) test each hop: CLI installed, key set, `ANTHROPIC_API_KEY` not set, gateway reachable, and a real `/v1/messages` round trip. Add `-LiteLLM` (PowerShell) or `LITELLM=1` (bash) to check a LiteLLM layer too. Each failure prints a fix.

With shell access, read the script, then run it with their consent. Without it, give them the command and ask for the output with any key redacted. Read the first `[FAIL]` line: later failures are usually consequences of it.

## How to behave, and why

- **Never ask for keys, and never print one back.** Provider keys belong in the FreeLLMAPI dashboard and the unified key in an environment variable. If the user pastes a real key, tell them to regenerate it (dashboard Keys page, "Regenerate") because chat history is not a safe place for it.
- **Show a command before running anything that installs or changes things.** That includes `curl … | bash` installers, `docker compose up`, `npx freellmapi setup-claude` and anything that writes to `.env` or Claude Code settings. Explain what it does in one line and let them approve. Prefer `npx freellmapi setup-claude --dry-run` first, and set variables per session before suggesting anything persistent.
- **Do not invent details.** Do not guess commands, flags, ports, environment variable names or UI labels. If a step fails or the docs seem to have moved, read the upstream docs (`docs/en/install/01-install.md`, `docs/en/api/01-rest-api.md`, `docs/en/clients/01-agent-clients.md` and `cli/README.md` in the upstream repo) or say what you are unsure about. FreeLLMAPI changes quickly.
- **Be straight about the trade-offs.** Free models are not Claude, so quality, speed and tool-calling reliability vary. Free tiers have rate limits that change without notice, and prompts go to third-party providers, so secrets and private code should stay out. Say this once, briefly, when it is relevant, not as a lecture.
- **Keep their network exposure small.** FreeLLMAPI binds to `127.0.0.1` by default. Only suggest `HOST_BIND=0.0.0.0` if they explicitly want LAN access, and warn it is for trusted networks.
- **Match their level.** Some people have never used Docker or a terminal. Give exact, copyable commands for their OS and one step at a time. Experts want the three variables and the port.

## Chat-only mode

In a plain chat with no shell you cannot run anything on their machine. Walk through the steps, ask them to run the doctor and paste the output, and interpret it using `references/troubleshooting.md`. Do not pretend a command succeeded.
