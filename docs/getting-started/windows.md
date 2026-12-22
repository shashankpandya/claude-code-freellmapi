---
description: Step-by-step Windows setup for Claude Code with LiteLLM and FreeLLMAPI.
---

# Windows setup

Windows is the primary platform for this project. Follow the [Quickstart](quickstart.md) using the PowerShell tabs. This page covers Windows-specific points.

## Windows-specific notes

- Both Windows PowerShell 5.1 and PowerShell 7 (`pwsh`) work. The startup script picks whichever is installed.
- If script execution is blocked, run once: `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.
- Use `127.0.0.1` rather than `localhost` if a service seems unreachable. Some setups resolve `localhost` to IPv6 first.
- Port already in use? `netstat -ano | findstr :4000`, then `Stop-Process -Id <pid>`.
- To stop everything: close the three windows, or `Get-Process litellm, python, node | Stop-Process`. Only do this if you do not have other Python or Node work running.

Run `.\scripts\doctor.ps1` after starting to verify each hop.
