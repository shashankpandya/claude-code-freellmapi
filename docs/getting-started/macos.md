---
description: Step-by-step macOS setup for Claude Code with LiteLLM and FreeLLMAPI.
---

# macOS setup

Follow the [Quickstart](quickstart.md) using the macOS / Linux tabs.

```bash
git clone https://github.com/shashankpandya/claude-code-freellmapi.git
cd claude-code-freellmapi
export FREELLMAPI_API_KEY="your-key"
./examples/start-freellmapi.sh   # terminal 1
./examples/start-litellm.sh      # terminal 2
./examples/start-claude.sh       # terminal 3
./scripts/doctor.sh              # verify every hop
```

If `./examples/*.sh` is not executable after download, run `chmod +x examples/*.sh scripts/*.sh`.
