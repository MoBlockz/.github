# MoBlockz Organization Defaults

This repository supplies organization-wide GitHub defaults, the one-way release contract for **MoBlockz** (`https://moblockz.com`), and shared AI coding rules distilled from our 35-repo OSS engineering study ([`Ty-Robb/agentic-oss-assessments`](https://github.com/Ty-Robb/agentic-oss-assessments)).

## What's Inside

- `.github/pull_request_template.md` — Automatically applied by GitHub to every repository in `MoBlockz` (`Observed / Not Run` and `Performance` disclosure).
- `GLOBAL_AGENTS.md` — Kid-safe MoBlockz rules, the official GitHub Release handoff flow, and core engineering guardrails.
- `docs/webdevcody-game-advice.md` — WebDevCody's level-design workflow (setting, map variants, gray-box tests, play, then polish), with a kid-friendly checklist and the full X thread.
- `OSS_PLAYBOOK.md` — Compact reference distilling our 35-repo OSS audit (`poteto`/`pstack`, `mattpocock/skills` & `sandcastle`, `BMAD`, `orca`, `opencode`, `openclaw`, `pi`, `cmux`, `paseo`, `OpenHands`, `t3code`) and New Project bootstrap checklist.
- `install-windows.ps1` / `install-mac.sh` — Idempotent one-line installers that sync `GLOBAL_AGENTS.md` into Claude Code, Codex, and Antigravity (using safe `<!-- moblockz-rules:start/end -->` markers), cache the OSS Engineering Playbook in `~/.moblockz/oss-playbook/`, and install **`pstack`** (`npx open-pstack`) plus **`mattpocock/skills`** into each detected harness without double-loading `~/.agents/skills`. Set `MOBLOCKZ_SKIP_SKILLS=1` to sync rules and playbook files only.

## One-Way Release Flow to `moblockz.com`

1. Iterate freely with normal commits and GitHub **Pre-releases** (`prerelease: true`) inside your game or Bedrock add-on repo. Do not push directly to `MoBlockz/website`.
2. When a game or add-on is tested and ready for `https://moblockz.com`, publish an **official (non-prerelease) GitHub Release** (for example `v1.0.0`).
3. The Mac mini release monitor detects official releases, runs QA, stages a `dev` PR + Vercel Preview, and promotes to `https://moblockz.com` after approval.

## Setup or Refresh on the Robbs PC (Windows PowerShell)

Run once in PowerShell (and re-run anytime to pull rule and OSS Playbook updates):

```powershell
irm https://raw.githubusercontent.com/MoBlockz/.github/main/install-windows.ps1 | iex
```

## Setup or Refresh on macOS

```sh
curl -fsSL https://raw.githubusercontent.com/MoBlockz/.github/main/install-mac.sh | bash
```

## Starting a New Game Repo

Create new repositories from **[MoBlockz/game-template](https://github.com/MoBlockz/game-template)** ("Use this template") so `AGENTS.md`, `CLAUDE.md`, `.gitignore`, and `.github/workflows/release-check.yml` are wired from commit 1.
