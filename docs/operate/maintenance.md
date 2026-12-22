---
description: Keep a FreeLLMAPI and Claude Code setup healthy. Updating, backups, key rotation, quota monitoring and uninstalling.
---

# Maintenance

| Task | How |
|---|---|
| Update FreeLLMAPI (Docker) | Re-run `curl -fsSL https://freellmapi.co/install.sh \| bash`. Your `.env` and key are kept. Or `docker pull ghcr.io/tashfeenahmed/freellmapi:latest` and `docker compose up -d`. |
| Update from source | `git pull && npm install`, then restart. |
| Update Claude Code | `npm install -g @anthropic-ai/claude-code@latest` |
| Update LiteLLM (if used) | `pip install -U "litellm[proxy]"` |
| Watch quotas | Dashboard → **Analytics**. Failures by provider show which free tier is exhausted. |
| Add capacity | Add more provider keys on the Keys page. Several keys per provider are supported. |
| Back up | Copy your `.env` (contains `ENCRYPTION_KEY`) and the SQLite database (`FREEAPI_DB_PATH`, or the `freellmapi-data` Docker volume). Without the key the stored provider keys cannot be decrypted. |
| Rotate the encryption key | [Procedure](../configuration/freellmapi.md#rotate-the-encryption-key) |
| Uninstall | `docker compose down -v` (**deletes data**), then remove the folder. |

!!! tip "After updating anything"
    Run the [doctor script](../help/doctor.md) and one tool-use prompt. Free model catalogs and provider limits change often, so recheck [Free models](../configuration/free-models.md) when quality or quotas shift.

Upstream release notes: [FreeLLMAPI releases](https://github.com/tashfeenahmed/freellmapi/releases).
