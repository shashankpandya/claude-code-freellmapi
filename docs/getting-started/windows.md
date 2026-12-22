---
description: Windows setup for Claude Code with FreeLLMAPI. Docker Compose, from source, the desktop app, and what to do about SmartScreen and Defender warnings.
---

# Windows setup

Follow the [Quickstart](quickstart.md) with the PowerShell tabs. This page adds Windows specifics.

## Install options

| Option | Notes |
|---|---|
| **Docker Compose** | Recommended. Commands in the Quickstart. Needs Docker Desktop. |
| **From source** | Needs Node.js 20.18+. See below. |
| **Desktop app** | Listens on **`http://127.0.0.1:31415`**, not 3001. Open its dashboard from the tray icon and use that address as `ANTHROPIC_BASE_URL`. [Microsoft Store](https://apps.microsoft.com/detail/9PBN6G8K2B7F) (signed), or an installer/zip from [GitHub Releases](https://github.com/tashfeenahmed/freellmapi/releases/latest). |
| Docker one-liner | Works only from WSL or another bash shell, not plain PowerShell. |

## From source {#from-source}

```powershell
git clone https://github.com/tashfeenahmed/freellmapi.git
cd freellmapi
npm install
$ENCRYPTION_KEY = node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
"ENCRYPTION_KEY=$ENCRYPTION_KEY`nPORT=3001" | Out-File -Encoding utf8 .env
npm run dev
```

Server on **:3001**, dashboard on **:5173**.

## Windows security warnings

The GitHub Windows builds of the desktop app are **not code-signed yet**, so Windows may warn. Upstream documents three cases ([source](https://github.com/tashfeenahmed/freellmapi/blob/main/docs/en/install/04-windows-warnings.md)):

1. **SmartScreen** ("Windows protected your PC"): after verifying the hash, choose *More info* then *Run anyway*.
2. **Smart App Control** blocks the unsigned .exe with no override. Install from the Microsoft Store or use Docker Compose instead.
3. **Defender** may quarantine the file as `Trojan:Win32/Wacatac.B!ml`. The `!ml` suffix means a machine-learning heuristic flagged it. Restore it from *Protection history* only after the hash matches.

Verify the download first and compare with the release page's SHA-256 list:

```powershell
Get-FileHash .\FreeLLMAPI-Setup-<version>.exe -Algorithm SHA256
```

If you would rather avoid any of this, use Docker Compose or run from source.

## Tips

- Both Windows PowerShell 5.1 and PowerShell 7 work with the scripts here.
- If scripts are blocked: `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.
- Port in use? `netstat -ano | findstr :3001`, then stop that process by its PID.
- Run `.\scripts\doctor.ps1` to verify.
