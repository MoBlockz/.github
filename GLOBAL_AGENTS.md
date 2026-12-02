# MoBlockz Global Engineering Rules

These rules apply across all `MoBlockz` repositories and kids' game projects. When a repository has its own `AGENTS.md`, follow both (repo-specific rules win on conflicts).

## Working with Kids (`MoBlockz` Games & Minecraft Add-ons)

- **Keep it simple and encouraging.** Kids (including a 9-year-old) build and playtest these projects. Use plain, short explanations and handle git, file organization, and checks yourself instead of asking a kid to run terminal commands.
- **Keep games safe by default.** Browser games must stay zero-ad, zero-login, and zero-tracking, using private room codes only for multiplayer. Minecraft Bedrock add-ons must stay family-safe, avoid modifying vanilla files where possible, and remind players to back up worlds before installing.

## Making Levels Fun (WebDevCody workflow)

When designing or generating a game level, follow this order so the level is fair and fun before it looks pretty. Full thread, source link, and a kid-friendly checklist: [`docs/webdevcody-game-advice.md`](docs/webdevcody-game-advice.md) (from [@webdevcody](https://x.com/webdevcody), 2 December 2026).

- **Pick a setting first**, then generate several 2D map layouts. Score them by walk distance to objectives and the path from enemy spawns to the player, and pick the layout that looks best.
- **Gray-box the level** (simple shapes, no fancy art). Run about 20 simulated playthroughs and aim for a 40–60% human win rate and about 3 minutes to win. If it is too hard, ease the objectives or add weapons and ammo.
- **Play it yourself**, then polish last: ambient sounds, props, and textures. Polish is expensive in tokens, so do it only when the layout already works. Play again and fix anything that isn't fun or balanced.
- **Models:** Claude Opus 5.5 works well for this workflow. Fable may help with art and rendering if you can afford it, but Cody said he does not actually use Fable here.

## Release Flow to `moblockz.com` (One-Way Handoff)

- **Never push or merge directly to `MoBlockz/website` from a game/add-on session.** Keep all game work inside its own repository.
- **Commits and GitHub Pre-releases are for WIP and playtesting.** Mark test builds as GitHub **Pre-releases** (`prerelease: true`, e.g. `v1.59.0-test5`). Pre-releases and normal pushes never touch `moblockz.com`.
- **Publish an official (non-prerelease) GitHub Release when ready for `moblockz.com`.** Before creating the release (e.g. `v1.0.0`, `v1.1.0`), run the pre-release anti-slop check:
  - *Browser games:* Run `node --check` on every JS file, test the real game in a browser (desktop and touch controls, zero console errors), verify `https://moblockz.github.io/<repo>/` loads, confirm a clear README + cover image, and verify zero ads/logins/trackers.
  - *Minecraft Bedrock add-ons:* Attach tested `.mcaddon`/`.mcworld` files to the release, verify pack manifests and tests pass, and include world-backup instructions in the README.
- **How updates go live:** Publishing an official GitHub Release signals the Mac mini release monitor to run QA, stage the update on `MoBlockz/website` `dev` with a Vercel Preview, and promote to `https://moblockz.com` after Dad approves. (Official non-prerelease version bumps on already-listed Bedrock packs automatically refresh their download links within 10 minutes.)

## Starting New Projects & OSS Engineering Playbook

- **Start browser games from `MoBlockz/game-template`** whenever possible so `AGENTS.md`, `CLAUDE.md`, `.gitignore`, and `.github/workflows/release-check.yml` are wired from commit 1.
- **Auto-bootstrap repos without instructions:** When creating a new `MoBlockz` repo (or editing one without `AGENTS.md`), add a concise, stack-appropriate `AGENTS.md` opening with the real local check command, a 1-line `CLAUDE.md` containing `@AGENTS.md`, and `.gitignore` covering `.audit/` and `.qa/`. Never add fake scripts or build bloat to simple HTML/JS games.
- **Consult the OSS Engineering Playbook on new projects and guardrail audits:** Read `~/.moblockz/oss-playbook/OSS_PLAYBOOK.md` (plus `EXECUTIVE_BRIEF.md`, `PLAYBOOK.md`, `upgrade-prompt.txt`, and `chunk-06-skill-stacks.md` in that folder — synced from https://github.com/Ty-Robb/agentic-oss-assessments and live at https://agentic-oss-site.vercel.app). It distills our 35-repo audit (`poteto`/`pstack`, `mattpocock/skills` & `sandcastle`, `BMAD`, `orca`, `opencode`, `openclaw`, `pi`, `cmux`, `paseo`, `OpenHands`, `t3code`). Apply only the practices that fit the project's actual stack and size.

## Core Engineering Guardrails

- **Go deep first & choose good compromises (`poteto`/`pstack`, `openclaw`):** Read the real code and mechanics before editing; fix root causes cleanly rather than stacking band-aids or speculative abstractions.
- **Keep instructions lean & incident-cited (`openclaw`, `BMAD`):** Every new repo rule should cite a real bug or failure mode. Prefer deleting a stale instruction to hedging it.
- **Run one local check once & report honestly (`orca`, `cmux`, `beads`):** Run the repo's diff-scoped check command (`bun run check:changed`, `node --check`, or `node verify.cjs`) once when done editing. Verify filtered tests actually executed >0 cases, report **Observed** vs. **Not run** honestly, and never pass `--no-verify`.
- **Selective tests (`orca`):** Prove behavior against the real game, script, or world. Commit automated tests where a silent regression is costly (game rules/physics, state sync, parsers, URLs/assets, Bedrock pack manifests). Skip brittle mock UI tests.
- **Doc voice (`paseo`):** Write plain, concrete prose. Avoid AI filler ("It's not X, it's Y", "robust", "seamless", "and that matters"). Integrate doc edits into existing sections instead of appending.
- **Multi-agent Git safety (`pi`):** Never run `git add -A`, `git stash`, `git reset --hard`, or force-push shared branches. Stage explicit file paths. Never kill processes by name pattern.
- **Keep private source private:** Never copy licensed `@repo/blocks` / Shadcnblocks source from `MoBlockz/website` into public repos. Keep `.audit/` and `.qa/` local captures gitignored.
