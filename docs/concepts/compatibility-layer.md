---
description: What the compatibility layer between Claude Code and OpenAI-style providers does, and where it can break.
---

# Compatibility layer

Two things differ between Claude Code and free providers: the **wire format** and the **feature set**.

| Concern | What happens |
|---|---|
| Request shape | Anthropic Messages (`/v1/messages`) is translated to OpenAI chat completions. FreeLLMAPI does this natively; LiteLLM can do it too. |
| Model names | Claude names are aliases routed to backend models. |
| Streaming, system prompts, tool use | Translated by the router. Quality depends on the backend model. |
| Anthropic-only fields | Unsupported ones are dropped (`drop_params: true` in LiteLLM) or not forwarded (`safeguards`, `anthropic-beta` in FreeLLMAPI). |
| Auto mode | Needs `CLAUDE_CODE_AUTO_MODE_SERVER=0` so classifier requests use the free pool. |
| Images | Only models with vision; PDFs are not passed through. |

Most "it doesn't work" cases are the backend model, not the translation: weak tool calling, small context, or exhausted quota. Start with the [doctor script](../help/doctor.md) and [Common errors](../help/common-errors.md).
