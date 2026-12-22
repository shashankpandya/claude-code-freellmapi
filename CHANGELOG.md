# Changelog

All notable changes to this project will be documented in this file.

## [Unreleased]

### Added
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