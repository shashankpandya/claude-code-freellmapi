---
description: Linux setup for Claude Code with FreeLLMAPI. Docker one-liner or Compose, and direct Claude Code connection.
---

# Linux setup

Follow the [Quickstart](quickstart.md) with the macOS / Linux tabs.

```bash
curl -fsSL https://freellmapi.co/install.sh | bash     # installs to ~/freellmapi and starts it
open http://localhost:3001                              # add a provider key, copy the freellmapi- key
export FREELLMAPI_API_KEY=freellmapi-your-unified-key
./examples/start-claude.sh                              # direct to FreeLLMAPI
./scripts/doctor.sh                                     # verify every hop
```

The one-liner needs Docker. Without Docker, run from source (Node.js 20.18+); see the Quickstart.

- Update later: re-run the install command; your `.env` and key are kept.
- Stop: `cd ~/freellmapi && docker compose stop freellmapi`.
- If `./examples/*.sh` is not executable: `chmod +x examples/*.sh scripts/*.sh`.
