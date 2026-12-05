#!/usr/bin/env bash
# Save the full GitHub discussion for each LLVM pull request listed in the
# Contributions section of the fuzz-fill README. Both sections are processed:
#
#   "Gaps filled in existing LLVM code" -> <OUTPUT_DIR>/existing-code/<number>.md
#   "Gaps detected on PRs"              -> <OUTPUT_DIR>/pr-gaps/<number>.md
#
# Usage (from the root of the fuzz-fill fork):
#   icst-2027/scripts/dump_pr_discussions.sh [README] [OUTPUT_DIR]
#
# Defaults:
#   README      README.md
#   OUTPUT_DIR  icst-2027/data/pr-discussions
#
# Requires the GitHub CLI (gh), logged in with `gh auth login`.

set -euo pipefail

README="${1:-README.md}"
OUT_ROOT="${2:-icst-2027/data/pr-discussions}"
REPO="llvm/llvm-project"

# Heading text -> output subdirectory
SECTIONS=("Gaps filled in existing LLVM code" "Gaps detected on PRs")
SUBDIRS=("existing-code" "pr-gaps")

command -v gh >/dev/null || { echo "error: gh (GitHub CLI) not found" >&2; exit 1; }
[[ -f "$README" ]] || { echo "error: $README not found" >&2; exit 1; }

dump_section() {
SECTION="$1"
OUT="$2"

# Collect PR numbers from llvm-project pull links inside the section.
# The section runs from the heading containing $SECTION to the next heading
# of the same or higher level.
mapfile -t PRS < <(
  awk -v section="$SECTION" '
    /^#+[[:space:]]/ {
      match($0, /^#+/); level = RLENGTH
      if (in_section && level <= start_level) { in_section = 0 }
      if (index($0, section)) { in_section = 1; start_level = level; next }
    }
    in_section { print }
  ' "$README" \
  | grep -oE 'llvm/llvm-project/pull/[0-9]+' \
  | grep -oE '[0-9]+$' \
  | awk '!seen[$0]++'
)

if [[ ${#PRS[@]} -eq 0 ]]; then
  echo "warning: no PR links found under a heading containing \"$SECTION\" in $README" >&2
  return 0
fi

echo "[$SECTION] Found ${#PRS[@]} PRs: ${PRS[*]}"
mkdir -p "$OUT"

for n in "${PRS[@]}"; do
  file="$OUT/$n.md"
  {
    gh pr view "$n" --repo "$REPO" \
      --json number,title,author,state,createdAt,mergedAt,url \
      --template '# #{{.number}} {{.title}}
Author: {{.author.login}} | State: {{.state}} | Opened: {{.createdAt}} | Merged: {{.mergedAt}}
{{.url}}

'
    echo "## Conversation comments"
    echo
    gh api --paginate "repos/$REPO/issues/$n/comments" \
      --jq '.[] | select(.user.type != "Bot") | "### \(.user.login) (\(.created_at))\n\n\(.body)\n"'
    echo "## Review summaries"
    echo
    gh api --paginate "repos/$REPO/pulls/$n/reviews" \
      --jq '.[] | select(.user.type != "Bot") | select(.body != "") | "### \(.user.login) [\(.state)] (\(.submitted_at))\n\n\(.body)\n"'
    echo "## Inline review comments"
    echo
    gh api --paginate "repos/$REPO/pulls/$n/comments" \
      --jq '.[] | select(.user.type != "Bot") | "### \(.user.login) on \(.path) (\(.created_at))\n\n\(.body)\n"'
  } > "$file"
  echo "saved $file"
done
}

for i in "${!SECTIONS[@]}"; do
  dump_section "${SECTIONS[$i]}" "$OUT_ROOT/${SUBDIRS[$i]}"
done