#!/usr/bin/env bash
# build.sh — Generate per-agent skill files from meta.yaml + content.md
#
# Usage:
#   ./build.sh                          # ビルド全スキル
#   ./build.sh <skill-dir-name>         # 指定スキルのみビルド
#
# Each skill directory must contain:
#   meta.yaml    - スキルのメタ情報 (name, title, description)
#   content.md   - スキル本文（共通本文、frontmatterなし）

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"

build_one() {
  local skill_dir="$1"
  cd "$ROOT/$skill_dir"

  if [[ ! -f meta.yaml || ! -f content.md ]]; then
    echo "  skip $skill_dir (meta.yaml or content.md missing)"
    return
  fi

  # meta.yaml から name / title / description を抽出
  local name title description
  name=$(grep "^name:" meta.yaml | sed 's/^name: *//')
  title=$(grep "^title:" meta.yaml | sed 's/^title: *//')
  description=$(awk '
    /^description: >$/ {flag=1; next}
    flag && /^[a-zA-Z_]/ {exit}
    flag && /^  / {sub(/^  +/, ""); printf "%s ", $0}
  ' meta.yaml | sed 's/ $//')

  echo "→ Building skill: $name"

  # 1. Claude Code
  mkdir -p claude-code
  {
    echo "---"
    echo "name: $name"
    echo "description: >"
    echo "  $description"
    echo "---"
    echo
    cat content.md
  } > claude-code/SKILL.md

  # 2. Cursor (.mdc)
  mkdir -p cursor
  {
    echo "---"
    echo "description: $description"
    echo "globs:"
    echo "alwaysApply: false"
    echo "---"
    echo
    cat content.md
  } > "cursor/$name.mdc"

  # 3. Codex (AGENTS.md)
  mkdir -p codex
  {
    echo "# $title"
    echo
    echo "> $description"
    echo
    cat content.md
  } > codex/AGENTS.md

  # 4. GitHub Copilot
  mkdir -p copilot
  # 4a. リポジトリ全体に常時適用される instructions
  {
    echo "# $title"
    echo
    echo "> $description"
    echo
    cat content.md
  } > copilot/copilot-instructions.md
  # 4b. 明示的に呼び出すprompt file
  {
    echo "---"
    echo "mode: agent"
    echo "description: $description"
    echo "---"
    echo
    cat content.md
  } > "copilot/$name.prompt.md"

  # 5. OpenClaw (Claude Code互換)
  mkdir -p openclaw
  {
    echo "---"
    echo "name: $name"
    echo "description: >"
    echo "  $description"
    echo "---"
    echo
    cat content.md
  } > openclaw/SKILL.md

  echo "  ✓ Generated: claude-code/ cursor/ codex/ copilot/ openclaw/"
}

if [[ $# -gt 0 ]]; then
  build_one "$1"
else
  # 全スキルディレクトリをビルド (meta.yamlを持つディレクトリを対象)
  for d in */; do
    if [[ -f "$d/meta.yaml" ]]; then
      build_one "${d%/}"
    fi
  done
fi

echo "Done."
