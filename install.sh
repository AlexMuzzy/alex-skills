#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$REPO_DIR/skills"

TARGETS=(
  "$HOME/.claude/skills"
  "$HOME/.agents/skills"
  "$HOME/.gemini/config/skills"
)

MODE="install"
DRY_RUN=false

usage() {
  cat <<'EOF'
Usage: ./install.sh [--uninstall] [--dry-run]

Symlinks every skill under skills/<name>/ into the global discovery directories
for Claude Code (~/.claude/skills), Codex / Agent Skills (~/.agents/skills),
and Antigravity (~/.gemini/config/skills).

Options:
  --uninstall  Remove symlinks managed by this repository
  --dry-run    Show planned changes without modifying the filesystem
  -h, --help   Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --uninstall) MODE="uninstall" ;;
    --dry-run) DRY_RUN=true ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 1 ;;
  esac
  shift
done

run() {
  if [[ "$DRY_RUN" == true ]]; then
    echo "  [dry-run] $*"
  else
    "$@"
  fi
}

install_skills() {
  for target_root in "${TARGETS[@]}"; do
    echo "Target: $target_root"
    if [[ ! -d "$target_root" ]]; then
      run mkdir -p "$target_root"
    else
      # Prune dangling symlinks pointing into a deleted/renamed skill in this repo.
      for entry in "$target_root"/*; do
        [[ -L "$entry" && ! -e "$entry" ]] || continue
        current="$(readlink "$entry")"
        if [[ "$current" == "$SKILLS_DIR/"* ]]; then
          echo "  prune   $(basename "$entry") (target removed)"
          run rm "$entry"
        fi
      done
    fi

    for skill_path in "$SKILLS_DIR"/*/; do
      [[ -d "$skill_path" ]] || continue
      skill_path="${skill_path%/}"
      skill_name="$(basename "$skill_path")"
      [[ -f "$skill_path/SKILL.md" ]] || continue

      dest="$target_root/$skill_name"
      if [[ -L "$dest" ]]; then
        current="$(readlink "$dest")"
        if [[ "$current" == "$skill_path" ]]; then
          echo "  ok      $skill_name"
        else
          echo "  update  $skill_name ($current -> $skill_path)"
          run ln -sfn "$skill_path" "$dest"
        fi
      elif [[ -e "$dest" ]]; then
        echo "  skip    $skill_name (exists and is not a symlink; remove manually to link)"
      else
        echo "  link    $skill_name -> $skill_path"
        run ln -s "$skill_path" "$dest"
      fi
    done
  done
}

uninstall_skills() {
  for target_root in "${TARGETS[@]}"; do
    [[ -d "$target_root" ]] || continue
    echo "Target: $target_root"

    for entry in "$target_root"/*; do
      [[ -L "$entry" ]] || continue
      current="$(readlink "$entry")"
      if [[ "$current" == "$SKILLS_DIR/"* ]]; then
        echo "  unlink  $(basename "$entry")"
        run rm "$entry"
      fi
    done
  done
}

if [[ "$MODE" == "install" ]]; then
  install_skills
else
  uninstall_skills
fi
