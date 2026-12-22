---
description: Run Claude Code on free LLM providers using LiteLLM and FreeLLMAPI. Setup guides for Windows, macOS and Linux, a doctor script, model routing, and troubleshooting.
hide:
  - navigation
---

# Run Claude Code on free LLMs

Claude Code speaks the Anthropic API. Free gateways like FreeLLMAPI speak the OpenAI API. **LiteLLM sits in the middle** and translates, so you can use Claude Code without a paid Anthropic key.

```text
Claude Code --(Anthropic API)--> LiteLLM :4000 --(OpenAI API)--> FreeLLMAPI :8082 --> providers
```

<div class="grid cards" markdown>

- :material-rocket-launch: **[Quickstart](getting-started/quickstart.md)**

    Running in about 10 minutes on Windows, macOS or Linux.

- :material-stethoscope: **[Doctor script](help/doctor.md)**

    One command that tests every hop and tells you what to fix.

- :material-alert-circle: **[Common errors](help/common-errors.md)**

    Search the error message you are seeing.

- :material-table: **[Free models](configuration/free-models.md)**

    Which providers and models work, limits, and a tool-calling test.

- :material-swap-horizontal: **[Model routing](configuration/model-routing.md)**

    Map Opus / Sonnet / Haiku to the backend models you want.

- :material-cog: **[LiteLLM config](configuration/litellm.md)**

    A working `model_list` you can copy.

- :material-help-circle: **[FAQ](help/faq.md)**

    Is it free? Is it safe? What works and what does not?

</div>

!!! note "What this is"
    A setup guide and example repository, not an installable package or a Claude "skill". It documents a working bridge so you can reproduce it instead of guessing.

## Contribute

Found something wrong or have a fix that worked for you? See [Community](project/community.md) and open a [Discussion](https://github.com/shashankpandya/claude-code-freellmapi/discussions) or PR. If this saved you time, a star on [GitHub](https://github.com/shashankpandya/claude-code-freellmapi) helps others find it.
