# OSS Safe Release

[日本語版 README (README.ja.md)](./README.ja.md)

**A lightweight, zero-dependency CLI & AI Agent Skill (Claude Code / Codex / Gemini CLI) that acts as a privacy & security gate before publishing projects to GitHub.**

---

## Why OSS Safe Release?

Dedicated secret scanners like **Gitleaks**, **TruffleHog**, and **GitHub Secret Scanning** excel at catching API keys and credentials—but when individual developers publish personal or AI-assisted tools as open source, leaks often come from things secret scanners do not block by default:

- Hardcoded macOS/Linux home paths (`/Users/<name>/...`)
- Personal email addresses or Tailscale CGNAT IPs (`RFC 6598 / 100.64.x.x`)
- Symlinks pulling in external personal folders
- Compiled binaries embedding local paths (`strings`)
- Screenshots or videos containing EXIF / PNG metadata
- Private `.git` history or real personal author emails

**OSS Safe Release does not replace Gitleaks, TruffleHog, or GitHub Secret Scanning—it integrates them** into a single pre-release workflow and reusable Agent Skill.

---

## Comparison & Integration

| Capability | Gitleaks / TruffleHog | GitHub Secret Scanning | OSS Safe Release |
| --- | --- | --- | --- |
| API keys & token detection | Core strength | Core strength | Integrates Gitleaks / TruffleHog + built-in fallback patterns |
| Hardcoded local home paths & Tailscale IPs | Custom rules needed | Not covered | Built-in |
| Symlink escape & forbidden file detection | Not covered | Not covered | Built-in |
| Compiled binary string inspection | Not covered | Not covered | `check-binary` |
| Image EXIF / metadata verification | Not covered | Not covered | `check-media` |
| Git noreply email & LICENSE check | Not covered | Not covered | Built-in |
| AI Agent Skill (Claude Code / Codex / Gemini CLI) | Not included | Not included | Included (`skills/oss-safe-release/SKILL.md`) |

---

## Quick Start

```bash
git clone https://github.com/ryukishirushi-ship-it/oss-safe-release.git
cd oss-safe-release

# Run full pre-release privacy & security audit on any repository
./bin/oss-safe-release audit /path/to/clean-oss-repo

# Check compiled binaries for embedded personal paths/emails
./bin/oss-safe-release check-binary /path/to/my-binary

# Check images for EXIF / extra metadata
./bin/oss-safe-release check-media /path/to/clean-oss-repo

# Generate a Markdown pre-release checklist
./bin/oss-safe-release checklist /path/to/clean-oss-repo
```

### Install as an AI Agent Skill

```bash
# Claude Code
ln -s "$(pwd)/skills/oss-safe-release" "$HOME/.claude/skills/oss-safe-release"

# Codex
ln -s "$(pwd)/skills/oss-safe-release" "$HOME/.codex/skills/oss-safe-release"
```

For Gemini CLI, reference `skills/oss-safe-release/SKILL.md` in your skill directory or workspace instructions.

### Use in GitHub Actions CI

Copy `templates/oss-safe-release-ci.yml` into your repository's `.github/workflows/` to run minimal-permission (`contents: read`) Gitleaks + `oss-safe-release` checks on every push and pull request.

---

## License

Released under the [MIT License](./LICENSE).
