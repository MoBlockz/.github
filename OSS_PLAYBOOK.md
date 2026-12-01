# MoBlockz OSS Engineering Playbook (Quick Reference)

Distilled from our primary-source audit of **35 agentic OSS repositories** (~3.04M combined stars) — including **Lauren Tan (`poteto`)'s `pstack`**, **Matt Pocock's `skills` & `sandcastle`**, `obra/superpowers`, `garrytan/gstack`, `github/spec-kit`, `BMAD-METHOD`, `Fission-AI/OpenSpec`, `stablyai/orca`, `opencode`, `openclaw`, `pi`, `cmux`, `paseo`, `beads`, `OpenHands`, and `t3code`.

- **Local synced files** (kept updated by `install-windows.ps1` / `install-mac.sh`):
  - `~/.moblockz/oss-playbook/OSS_PLAYBOOK.md` (this quick reference)
  - `~/.moblockz/oss-playbook/EXECUTIVE_BRIEF.md` (5-minute briefing across all 35 repos)
  - `~/.moblockz/oss-playbook/PLAYBOOK.md` (full 35-repo matrix + Tier 1-3 adoption playbook)
  - `~/.moblockz/oss-playbook/upgrade-prompt.txt` (stack-aware Week 1 repo audit & hardening prompt)
  - `~/.moblockz/oss-playbook/chunk-06-skill-stacks.md` (`poteto`/`pstack`, `mattpocock`, `superpowers`, `gstack`, `spec-kit`, `BMAD`, `OpenSpec`)
- **Installed skill stacks** (wired by `install-windows.ps1` / `install-mac.sh`):
  - **`pstack`** (`cursor/plugins/pstack` via `npx open-pstack` / `michael-denyer/pstack-claude`) — `/poteto-mode`, `/unslop`, `/blast-radius`, `/interrogate`, `/create-verification-skill`, `/create-formal-verification-skill` (installed per detected harness without double-loading `~/.agents/skills`).
  - **`mattpocock/skills`** (`mattpocock-skills@claude-plugins-official` / `mattpocock/skills`) — `/grill-me`, `/grill-with-docs`, `GLOSSARY.md`, `/implement-spec`, fresh-context subagent workflows.
- **Online (always latest):**
  - Repository: https://github.com/Ty-Robb/agentic-oss-assessments
  - Interactive explorer: https://agentic-oss-site.vercel.app

---

## 1. Core Principles to Apply on Every Project

1. **Go deep first, cut slop (`poteto` / `pstack`):**
   - *"If you want to go fast, go deep first."* Read the actual code, game loop, or pack manifests before patching. Fix root causes cleanly instead of stacking band-aids.
   - Check blast radius and state transitions on tricky logic (multiplayer sync, collisions, save data, Minecraft entity/script events).
2. **Small composable habits over heavy ceremony (`mattpocock/skills`, `gstack`):**
   - Skills organize alignment, review, and shipping checklists; **mechanical checks** (syntax checks, linters, real runtime tests, release CI) are what stop regressions.
   - Clarify requirements before coding when a request is ambiguous, and add a short `GLOSSARY.md` if a project invents domain terms or custom game rules.
   - Whenever dispatching a subagent, start it with a **fresh context window** instead of inheriting noisy parent history.
3. **Lean, incident-cited `AGENTS.md` (`openclaw`, `BMAD`, `t3code`):**
   - *"Length and ambiguity are paid on every run. Prefer deleting an instruction to hedging it."*
   - Keep root `AGENTS.md` short and open with the exact real check command. Put a 1-line `@AGENTS.md` include in `CLAUDE.md` (safe on Windows; never duplicate the whole file).
   - Every new rule added to a repo's `AGENTS.md` should cite a real bug or failure mode from that repo.
4. **Move repeat mistakes into mechanical checks (`sandcastle`, `orca`, `opencode`, `paseo`):**
   - When the same bug happens twice, encode it in a real check (`node --check`, linter rule, manifest validator, or release workflow) instead of adding another paragraph of prose.
   - Run one fast diff-scoped check once (`check:changed`, `verify`, or `node --check`). Never pass `--no-verify`.
5. **Selective tests + honest reporting (`orca`, `cmux`, `beads`, `OpenHands`):**
   - Prove behavior against the real game, CLI, or Bedrock world. Commit automated tests only where a silent regression is costly (physics/rules, state sync, parsers/codecs, asset/pack manifests, security boundaries, cross-platform paths). Skip brittle mock UI tests.
   - Always report **Observed** vs. **Not run** honestly, verify filtered test commands actually ran >0 tests, and never fabricate results when evidence runs out.
6. **Multi-agent Git safety & plain doc voice (`pi`, `paseo`, `oh-my-openagent`):**
   - Never run `git add -A`, `git stash`, `git reset --hard`, or force-push shared branches. Stage explicit file paths. Never kill processes by name pattern.
   - Keep local screenshots and scratch logs inside gitignored `.audit/` or `.qa/`.
   - Write concrete, plain prose without AI filler (`"It's not X, it's Y"`, `"robust"`, `"seamless"`, `"and that matters"`). Integrate doc updates into existing sections instead of appending.

---

## 2. New Project Bootstrap Checklist

Adapt every step to the project's actual stack and size. Skip controls that do not apply.

1. **Choose the lightest stack that works:**
   - *Browser games:* Static HTML/CSS/JS playable directly on GitHub Pages (start from `MoBlockz/game-template` so `AGENTS.md`, `CLAUDE.md`, `.gitignore`, and `.github/workflows/release-check.yml` are pre-wired).
   - *Minecraft Bedrock add-ons:* Clean Behavior/Resource packs with automated manifest/pack validation and clear world-backup install steps.
   - *Larger TypeScript/web apps:* Add a single `check:changed` script (formatter/linter + affected typecheck/tests) and keep dependencies lean.
2. **Wire single-source instructions on commit 1:**
   - Concise root `AGENTS.md` opening with the real local check command.
   - 1-line `CLAUDE.md` containing `@AGENTS.md`.
   - `.gitignore` excluding `.audit/`, `.qa/`, `.env`, `node_modules/`, and OS junk.
3. **If shipping custom agent skills (`SKILL.md`):**
   - Validate YAML frontmatter in CI, keep skill descriptions concise, avoid double-loading `~/.agents/skills`, and mark manual/destructive skills with **both** `disable-model-invocation: true` (Claude) and `agents/openai.yaml` (`policy.allow_implicit_invocation: false`) for Codex.
4. **Ship via official GitHub Releases (never push directly to `MoBlockz/website`):**
   - Use normal commits and GitHub **Pre-releases** (`prerelease: true`) while building and playtesting.
   - Publish an **official (non-prerelease) GitHub Release** (`v1.0.0`, `v1.1.0`, etc.) only after running the pre-release check and testing the real build.

---

## 3. Anti-Patterns to Avoid (From Postmortems)

- **Duplicated or bloated `AGENTS.md` / `CLAUDE.md` files** that burn tokens every turn and drift out of sync.
- **Warning-only checks or `continue-on-error` gates** that let broken builds slip through silently.
- **Committing generated bundles or `.audit/` / `.qa/` scratch captures** into git.
- **Blindly installing unvetted third-party prompt/skill packs** (prompt packages carry the same supply-chain risk as code packages).
- **Over-building CI or abstractions ahead of project size** (a single-file Three.js game does not need a bundler or 20 workflows).
