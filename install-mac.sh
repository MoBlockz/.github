#!/usr/bin/env bash
set -euo pipefail

RULES_URL="https://raw.githubusercontent.com/MoBlockz/.github/main/GLOBAL_AGENTS.md"
START_MARKER="<!-- moblockz-rules:start -->"
END_MARKER="<!-- moblockz-rules:end -->"

TMP_RULES="$(mktemp)"
trap 'rm -f "$TMP_RULES"' EXIT

curl -fsSL "$RULES_URL" -o "$TMP_RULES"

TARGETS=(
  "$HOME/.claude/CLAUDE.md"
  "$HOME/.codex/AGENTS.md"
  "$HOME/.gemini/config/AGENTS.md"
)

for TARGET in "${TARGETS[@]}"; do
  mkdir -p "$(dirname "$TARGET")"
  node -e '
    const fs = require("node:fs");
    const target = process.argv[1];
    const body = fs.readFileSync(process.argv[2], "utf8").trim();
    const start = process.argv[3];
    const end = process.argv[4];
    const block = `${start}\n${body}\n${end}`;
    let existing = fs.existsSync(target) ? fs.readFileSync(target, "utf8") : "";
    const esc = (s) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    const re = new RegExp(`${esc(start)}[\\s\\S]*?${esc(end)}`);
    let next;
    if (re.test(existing)) {
      next = existing.replace(re, () => block);
    } else if (existing.trim().length > 0) {
      next = `${existing.trimEnd()}\n\n${block}\n`;
    } else {
      next = `${block}\n`;
    }
    fs.writeFileSync(target, next, "utf8");
    console.log(`Updated: ${target}`);
  ' "$TARGET" "$TMP_RULES" "$START_MARKER" "$END_MARKER"
done

PLAYBOOK_DIR="$HOME/.moblockz/oss-playbook"
mkdir -p "$PLAYBOOK_DIR"

sync_doc() {
  local name="$1"
  local url="$2"
  curl -fsSL "$url" -o "$PLAYBOOK_DIR/$name"
  echo "Synced: $PLAYBOOK_DIR/$name"
}

sync_doc "OSS_PLAYBOOK.md" "https://raw.githubusercontent.com/MoBlockz/.github/main/OSS_PLAYBOOK.md"
sync_doc "EXECUTIVE_BRIEF.md" "https://raw.githubusercontent.com/Ty-Robb/agentic-oss-assessments/main/synthesis/EXECUTIVE_BRIEF.md"
sync_doc "PLAYBOOK.md" "https://raw.githubusercontent.com/Ty-Robb/agentic-oss-assessments/main/synthesis/PLAYBOOK.md"
sync_doc "upgrade-prompt.txt" "https://raw.githubusercontent.com/Ty-Robb/agentic-oss-assessments/main/distribution/upgrade-prompt.txt"
sync_doc "chunk-06-skill-stacks.md" "https://raw.githubusercontent.com/Ty-Robb/agentic-oss-assessments/main/chunks/chunk-06-skill-stacks/SUMMARY.md"

if [[ "${MOBLOCKZ_SKIP_SKILLS:-0}" != "1" ]]; then
  echo ""
  echo "Installing OSS skill stacks (pstack + mattpocock/skills)..."

  if command -v npx >/dev/null 2>&1; then
    npx --yes open-pstack --yes || echo "Warning: open-pstack failed; run 'npx open-pstack' manually to inspect."
  else
    echo "Skipped pstack: 'npx' (Node.js 20+) not found on PATH."
  fi

  if command -v claude >/dev/null 2>&1; then
    claude plugin install mattpocock-skills@claude-plugins-official \
      || echo "Warning: could not install mattpocock-skills for Claude Code."
  fi

  if command -v codex >/dev/null 2>&1; then
    codex plugin marketplace add mattpocock/skills || true
    codex plugin add mattpocock-skills@mattpocock \
      || echo "Warning: could not install mattpocock-skills for Codex."
  fi

  if command -v agy >/dev/null 2>&1; then
    MP_CACHE_DIR="$(find "$HOME/.claude/plugins/cache/claude-plugins-official/mattpocock-skills" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort -V | tail -n 1 || true)"
    if [[ -n "$MP_CACHE_DIR" && -d "$MP_CACHE_DIR" ]]; then
      agy plugin install "$MP_CACHE_DIR" \
        || echo "Warning: could not install mattpocock-skills for Antigravity."
    elif command -v git >/dev/null 2>&1; then
      TMP_MP="$(mktemp -d)"
      if git clone --depth 1 https://github.com/mattpocock/skills.git "$TMP_MP" >/dev/null 2>&1; then
        agy plugin install "$TMP_MP" \
          || echo "Warning: could not install mattpocock-skills for Antigravity."
      fi
      rm -rf "$TMP_MP"
    fi
  fi
fi

echo ""
echo "Done! MoBlockz rules, the OSS Playbook, pstack, and mattpocock/skills are ready."
