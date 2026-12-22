# Security Policy

## Reporting a vulnerability

Please **do not open a public issue** for a security problem.

Report it privately through GitHub: **Security tab → Report a vulnerability** on this repository.
Include steps to reproduce, impact, and affected files. You will get a reply as soon as the maintainer can.

## Scope

This repository contains documentation and example scripts only. Relevant issues include example configs that leak secrets, insecure defaults in scripts, or docs that recommend unsafe practices (for example binding services to `0.0.0.0` without authentication).

## Handling keys

- Never commit `.fcc_env`, `.env`, or API keys (they are in `.gitignore`).
- Keep FreeLLMAPI and LiteLLM bound to `127.0.0.1` unless you add authentication.
- Redact keys and tokens before pasting logs into issues.
