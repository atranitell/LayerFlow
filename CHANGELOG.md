# Changelog

All notable changes to LayerFlow will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.2.0] - 2026-03-26

### Added
- **Claude Code support** — 7 slash commands in `commands/` directory mirroring all Cursor skills
- **Dual-platform installer** — `install.sh` auto-detects Cursor/Claude Code, supports `--cursor`, `--claude`, `--both` flags
- `CLAUDE.md` project-level rules template for Claude Code (combines code + commit conventions)

### Changed
- Updated README.md and README.zh-CN.md to reflect dual-platform support
- Updated docs (getting-started, FAQ) with Claude Code instructions
- Added Claude Code badge alongside Cursor badge
- Installer now shows platform-specific quick start instructions

## [0.1.0] - 2026-03-25

### Added
- Initial alpha release
- Complete document-driven development workflow
- Seven composable Cursor Agent Skills
- `memory_bank/` architecture for context persistence
- Support for any project type (web, mobile, CLI, backend, etc.)
- Two workflow paths: small projects and complex projects
- `install.sh` for one-command setup
- English and Chinese README

[Unreleased]: https://github.com/layerflow-dev/layerflow/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/layerflow-dev/layerflow/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/layerflow-dev/layerflow/releases/tag/v0.1.0
