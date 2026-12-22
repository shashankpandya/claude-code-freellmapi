---
description: Run Claude Code on free LLM providers using LiteLLM and FreeLLMAPI. Setup guides for Windows, macOS and Linux, a doctor script, model routing, and troubleshooting.
hide:
  - navigation
---

# Run Claude Code on free LLMs

[FreeLLMAPI](https://github.com/tashfeenahmed/freellmapi) stacks the free tiers of many LLM providers behind one local endpoint, and it speaks Anthropic's API too. **Claude Code connects to it directly.** LiteLLM is optional.

```text
Claude Code --(Anthropic API)--> FreeLLMAPI :3001 --> free providers
```

![Claude Code + FreeLLMAPI overview: how it works, 4-step setup, common pitfalls](assets/diagrams/claude-code-gateway.png)

<div class="grid cards" markdown>

- :material-rocket-launch: **[Quickstart](getting-started/quickstart.md)**

    Running in about 10 minutes on Windows, macOS or Linux, no LiteLLM needed.

- :material-stethoscope: **[Doctor script](help/doctor.md)**

    One command that tests every hop and tells you what to fix.

- :material-alert-circle: **[Common errors](help/common-errors.md)**

    Search the error message you are seeing.

- :material-table: **[Free models](configuration/free-models.md)**

    Which providers and models work, limits, and a tool-calling test.

- :material-swap-horizontal: **[Model routing](configuration/model-routing.md)**

    Map Opus / Sonnet / Haiku to the backend models you want.

- :material-cog: **[LiteLLM (optional)](configuration/litellm.md)**

    When it is worth adding, and a working config.

- :material-help-circle: **[FAQ](help/faq.md)**

    Is it free? Is it Claude? Is it safe?

</div>

!!! note "What this is"
    A setup guide and example repository, not an installable package or a Claude "skill". It documents a working bridge so you can reproduce it instead of guessing.

## Contribute

Found something wrong or have a fix that worked for you? See [Community](project/community.md) and open a [Discussion](https://github.com/shashankpandya/claude-code-freellmapi/discussions) or PR. If this saved you time, a star on [GitHub](https://github.com/shashankpandya/claude-code-freellmapi) helps others find it.
