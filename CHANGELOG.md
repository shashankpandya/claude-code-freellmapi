# Changelog

All notable changes to this project will be documented in this file.

## [Unreleased]

## [1.1.1] - 2026-12-31

### Added
- Common errors and the `claude-code-free-setup` skill: fix for Windows 11 localhost connections that hang when BBR2 is on.

## [1.1.0] - 2026-12-22

### Added
- `claude-code-free-setup` Claude skill (`skills/claude-code-free-setup/`, also attached to the release as a `.skill` file). It guides installing FreeLLMAPI, pointing Claude Code at it, verifying the setup and fixing common errors, and bundles the doctor scripts and test cases.
- CI check that the skill's doctor scripts stay in sync with `scripts/`.

### Fixed
- Docs now say the FreeLLMAPI desktop app listens on `127.0.0.1:31415`, not port 3001.

## [1.0.0] - 2026-12-22

### Added
- Docs rewritten against upstream FreeLLMAPI: direct Claude Code connection (no LiteLLM required), correct install options, port 3001, unified `freellmapi-` key, model aliases, Windows security warnings.
- Free models page with provider overview, selection criteria, tool-calling test and a community-tested table.
- Documentation site (MkDocs Material, searchable) published to GitHub Pages.
- `scripts/doctor.ps1` / `scripts/doctor.sh` end-to-end health check.
- `examples/start-*.sh` for macOS/Linux.
- Issue forms requiring doctor output; Dependabot.

### Changed
- All docs consolidated under `docs/` (single source, grouped by Get started / Configure / Operate / Help / Concepts).
- README rewritten as a short landing page.
- `SECURITY.md` now asks for private vulnerability reports.

### Fixed
- `examples/litellm-config.yaml` now uses valid LiteLLM syntax and port 8082.
- CI now genuinely validates YAML, PowerShell syntax and docs links.
- `combined-startup.ps1` works without PowerShell 7.

### Removed
- Content that described another project's setup (`fcc-server`, `.fcc_env`, port 8082) and unverified configuration references (`advanced`, `maintenance` internals).
- Stale architecture infographic.
- `test-prompts.ps1` simulated tests replaced with real `claude -p` runs.
- Duplicate/stub docs (`guides/`, old root and `docs/` copies), empty `src/`, `public/`, `package.json`.

## [0.1.0] - 2026-06-02

### Added
   - Initial repository setup with basic files and documentation.
   - Detailed installation guides for Windows, Linux, and macOS.
   - Configuration examples for FreeLLMAPI and LiteLLM.
   - Troubleshooting guides and FAQ.
   - Security guidelines and contributing guidelines.

### Changed

### Fixed

### Removed