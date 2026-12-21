---
name: oss-safe-release
description: Privacy-first workflow and pre-release security gate for safely publishing personal or AI-assisted projects to GitHub as open source. Works with Claude Code, Codex, and Gemini CLI.
---

# OSS Safe Release Skill

Use this skill whenever preparing a local tool, script, or app for public open-source release on GitHub. **Preventing personal data and secret leaks always takes priority over shipping speed.**

## Core Rules

1. **Never publish a personal working directory directly.** Create a clean staging directory and copy only allowlisted files (`cp -P`, never follow symlinks).
2. **Never carry over private `.git` history.** Initialize a fresh repository and set a GitHub `noreply` author email locally.
3. **Never push, create a public repository, publish a release, or post externally without explicit user approval.**
4. **Never print raw secret values** in terminal output, logs, or reports—report file path and line number only.
5. **Integrate, don't replace, dedicated secret scanners.** Pair `oss-safe-release audit` with Gitleaks, TruffleHog, and GitHub Secret Scanning / Push Protection.

## Standard Workflow

1. **Inventory & Allowlist**: Identify required source files, check third-party licenses, and list excluded personal/business data.
2. **Clean Extraction**: Copy allowlisted files into a dedicated directory (`cp -P`), sanitize personal bundle IDs/paths, and run `git init -b main`.
3. **Audit**: Run `oss-safe-release audit .`, `oss-safe-release check-media .`, and `oss-safe-release check-binary <bin...>` (for compiled releases).
4. **Docs & CI**: Ensure `LICENSE`, `README.md`, `SECURITY.md`, `PRIVACY.md`, `.gitignore`, `.gitleaks.toml`, Dependabot, and minimal-permission GitHub Actions CI (`contents: read`) are present.
5. **Approval Gate**: Generate `oss-safe-release checklist` and present the file list, audit results, license choice, and residual risks to the user before pushing.
