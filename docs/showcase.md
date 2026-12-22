# Setup Showcase: Visual Reference

This document provides a visual reference of a successful Claude Code + FreeLLMAPI + LiteLLM setup. These screenshots from a live environment demonstrate the expected behavior, terminal outputs, and configuration flow.

---

## 1. Claude Code responding through the gateway

Claude Code on Windows, launched from a start script, answering prompts with a free backend model.

![Setup Step 1](assets/screenshots/image-1780370626727.png)
*Figure 1: Claude Code launched from `start-claude.ps1` on Windows, answering `hello` and a React hooks prompt.*

![Setup Step 2](assets/screenshots/image-1780370775008.png)
*Figure 2: A long answer streamed back (a beginner roadmap for learning system design).*

---

## 2. Tool use

Claude Code creating files through its tools. This is the part that depends most on the backend model.

![Service Start 1](assets/screenshots/image-1780370832288.png)
*Figure 3: Claude Code using its file-creation tool (`Navbar.tsx`). Tool use works through the gateway.*

![Service Start 2](assets/screenshots/image-1780370858303.png)
*Figure 4: Claude Code writing multiple files for a React + Tailwind navbar task.*

---

## 3. Long reasoning, and FreeLLMAPI running

A long comparison answer, and the FreeLLMAPI server started from source.

![Configuration 1](assets/screenshots/image-1780370901060.png)
*Figure 5: A long reasoning answer (Next.js vs Remix vs Astro).*

![Configuration 2](assets/screenshots/image-1780370949173.png)
*Figure 6: FreeLLMAPI started with `npm run dev`: server on :3001, dashboard on :5173.*

---

## 4. LiteLLM (optional) and the dashboard

The optional LiteLLM proxy with Claude-name aliases, and FreeLLMAPI's Keys page.

![Interaction 1](assets/screenshots/image-1780370985601.png)
*Figure 7: The optional LiteLLM proxy on :4000 with the aliases `claude-opus-4-8`, `claude-sonnet-4-0`, `claude-3-5-haiku`.*

![Interaction 2](assets/screenshots/image-1780371048797.png)
*Figure 8: The FreeLLMAPI dashboard Keys page: unified key, base URL and the provider list.*

---

## 5. Analytics and the launch script

Usage across providers after a week, and the script that starts the whole chain.

![Validation 1](assets/screenshots/image-1780371074807.png)
*Figure 9: The FreeLLMAPI Analytics page after a week of use: requests spread across providers.*

![Validation 2](assets/screenshots/image-1780371407469.png)
*Figure 10: The author's start script: FreeLLMAPI, LiteLLM, then Claude Code with the unified key as the auth token.*

---

> **Note**: These screenshots are provided by the community to assist new users. API keys and sensitive information have been redacted for security.

[Back to Quick Start](getting-started/quickstart.md) | [Back to home](index.md)
