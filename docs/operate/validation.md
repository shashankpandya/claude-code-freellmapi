---
description: Confirm Claude Code works end to end through FreeLLMAPI, with the doctor script and a short set of test prompts.
---

# Validation

## 1. Run the doctor

=== "Windows (PowerShell)"

    ```powershell
    $env:FREELLMAPI_API_KEY = "freellmapi-your-unified-key"
    .\scripts\doctor.ps1            # add -LiteLLM if you use the LiteLLM layer
    ```

=== "macOS / Linux"

    ```bash
    export FREELLMAPI_API_KEY=freellmapi-your-unified-key
    ./scripts/doctor.sh             # LITELLM=1 ./scripts/doctor.sh with LiteLLM
    ```

## 2. Try prompts in Claude Code

| Prompt | What it proves | A good result |
|---|---|---|
| `hello` | Basic round trip and streaming | A short greeting, no error |
| `Explain React hooks in 5 simple points` | Longer streamed answer | Five coherent points |
| `Create a responsive React + Tailwind navbar with a dark mode toggle` | **Tool use** (Claude Code writes files) | Claude Code shows file writes, such as `Navbar.tsx` |
| `Compare Next.js, Remix and Astro for a portfolio site` | Long reasoning output | Structured comparison |

The tool-use prompt is the real test. If a model only prints code and never writes files, it has weak tool calling: see [Free models](../configuration/free-models.md#test-a-model-yourself).

Non-interactive batch: `.\examples\test-prompts.ps1` runs prompts with `claude -p` and reports pass/fail.

## 3. See which model answered

In the FreeLLMAPI dashboard, **Analytics** shows requests, success rate, tokens and latency per provider, and **Playground** lets you test a model directly. Via API, the `X-Routed-Via` response header names the provider and model.

See [the showcase](../showcase.md) for what a working setup looks like.
