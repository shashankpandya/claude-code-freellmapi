# Install FreeLLMAPI and connect Claude Code

Pick the lightest option that fits the user. Source: upstream `docs/en/install/01-install.md` (checked 2026-12-22).

## Choosing

| Situation | Use |
|---|---|
| macOS or Linux, Docker installed | Docker one-liner |
| Windows with Docker Desktop | Docker Compose (PowerShell variant) |
| No Docker, has Node.js 20.18+ | From source |
| Wants no terminal setup | Desktop app: Microsoft Store (Windows, signed) or GitHub Releases |

Default port is **3001** for Docker, Compose and source installs. The **desktop app** listens on **`127.0.0.1:31415`** instead, so everything below that says `localhost:3001` becomes `http://127.0.0.1:31415` for desktop users. Before telling someone to install Docker, check whether they can use the desktop app or Node.js instead.

## Docker one-liner (macOS/Linux, or Windows via WSL)

```bash
curl -fsSL https://freellmapi.co/install.sh | bash
```

Creates `~/freellmapi`, generates an encryption key, pulls the image and starts it. Re-running keeps `.env` and updates to the latest image. Explain this to the user before they pipe a script to bash; the script is readable at https://freellmapi.co/install.sh.

## Docker Compose

macOS/Linux:

```bash
git clone https://github.com/tashfeenahmed/freellmapi.git
cd freellmapi
ENCRYPTION_KEY="$(openssl rand -hex 32)"
printf "ENCRYPTION_KEY=%s\nPORT=3001\n" "$ENCRYPTION_KEY" > .env
docker compose up -d
```

Windows PowerShell:

```powershell
git clone https://github.com/tashfeenahmed/freellmapi.git
cd freellmapi
$Bytes = New-Object Byte[] 32
[Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($Bytes)
$ENCRYPTION_KEY = -join ($Bytes | ForEach-Object { "{0:x2}" -f $_ })
"ENCRYPTION_KEY=$ENCRYPTION_KEY`nPORT=3001" | Out-File -Encoding utf8 .env
docker compose up -d
```

Logs: `docker compose logs -f freellmapi`. Stop: `docker compose stop freellmapi`. `docker compose down -v` deletes the data volume.

## From source (Node.js 20.18+)

```bash
git clone https://github.com/tashfeenahmed/freellmapi.git
cd freellmapi
npm install
ENCRYPTION_KEY="$(node -e 'console.log(require("crypto").randomBytes(32).toString("hex"))')"
printf "ENCRYPTION_KEY=%s\nPORT=3001\n" "$ENCRYPTION_KEY" > .env
npm run dev
```

PowerShell `.env` line: `$ENCRYPTION_KEY = node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"` then `"ENCRYPTION_KEY=$ENCRYPTION_KEY`nPORT=3001" | Out-File -Encoding utf8 .env`.

`npm run dev` serves the API on `:3001` and the dashboard on `:5173`. If `better-sqlite3` fails to install, Node 22.13+ lets FreeLLMAPI use built-in `node:sqlite`, or use Docker.

## Windows desktop-app warnings

GitHub builds are not code-signed yet, so Windows may show SmartScreen, Smart App Control or a Defender detection such as `Trojan:Win32/Wacatac.B!ml` (a machine-learning heuristic). Tell them to verify the download first:

```powershell
Get-FileHash .\FreeLLMAPI-Setup-<version>.exe -Algorithm SHA256
```

and compare with the SHA-256 on the release page. If it matches: SmartScreen "More info" then "Run anyway". Smart App Control has no override, so use the Microsoft Store build or Docker Compose. If it does not match, they must not run it. Never tell someone to disable Defender.

## Desktop app specifics

- Open the dashboard from the tray icon: **Open Dashboard**. Copy the unified key from the tray popover (**Copy Key**) or from the Keys page.
- It has no username or password, so there is no first-run account or setup code.
- Claude Code settings: `ANTHROPIC_BASE_URL=http://127.0.0.1:31415`, `ANTHROPIC_AUTH_TOKEN=<unified key>`, `CLAUDE_CODE_AUTO_MODE_SERVER=0`.
- Quit from the tray menu (**Quit FreeLLMAPI**).

## After install

1. Open the dashboard: `http://localhost:3001` (`:5173` with `npm run dev`; tray icon, **Open Dashboard**, for the desktop app). With Docker Compose the first account is created in a browser on the same machine without a code. If the log shows `First-run setup code: <code>`, enter it.
2. **Keys** page: add at least one free provider key, then copy the unified `freellmapi-…` key at the top.
3. Set the three environment variables from SKILL.md, in the same terminal they will run `claude` from.
4. Run the doctor, then one prompt that makes Claude Code write a file.

Optional shortcuts: `npx freellmapi launch` runs Claude Code with credentials injected only into that process. `npx freellmapi setup-claude --url http://localhost:3001 --dry-run` previews what it would write; the real run merges into existing configuration and makes a timestamped backup first. No undo is documented, so mention the backup.

## Provider keys from the CLI

The `keys` commands need the dashboard session token, not the unified key:

```bash
export FREELLMAPI_URL=http://localhost:3001
export FREELLMAPI_DASHBOARD_TOKEN='<dashboard-session-token>'
npx freellmapi keys add groq
npx freellmapi keys list
npx freellmapi keys test groq
```

Most people should use the dashboard instead.
