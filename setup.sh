#!/usr/bin/env bash
# Turns a fresh copy of this template into a project (Linux, macOS, Git Bash). Same steps as setup.ps1.
#
#   ./setup.sh "My Project"                             # repo name defaults to the folder name
#   ./setup.sh "My Project" my-project "npm run build"
#
#   - fills {{PROJECT_NAME}} and {{BUILD_COMMAND}} in AGENTS.md and PROGRESS.md
#   - replaces the README with a one-line project README
#   - git-ignores and untracks the local working notes: AGENTS.md, CLAUDE.md, PROGRESS.md, .claude/
#   - points origin at the new repo if it still points at the template
#   - deletes both setup scripts
set -euo pipefail

name=${1:-}
[ -n "$name" ] || { echo "usage: ./setup.sh \"Project name\" [repo] [build command]" >&2; exit 1; }
cd "$(dirname "$0")"
repo=${2:-$(basename "$PWD")}
build=${3:-}

# Literal replacement, safe for any character in the value.
fill() {
  KEY=$2 VALUE=$3 awk '
    { out = ""; rest = $0
      while (i = index(rest, ENVIRON["KEY"])) {
        out = out substr(rest, 1, i - 1) ENVIRON["VALUE"]
        rest = substr(rest, i + length(ENVIRON["KEY"]))
      }
      print out rest }' "$1" > "$1.tmp"
  mv "$1.tmp" "$1"
}

for file in AGENTS.md PROGRESS.md; do
  fill "$file" '{{PROJECT_NAME}}' "$name"
  if [ -n "$build" ]; then fill "$file" '{{BUILD_COMMAND}}' "$build"; fi
done

printf '# %s\n' "$name" > README.md

if ! grep -qx 'AGENTS.md' .gitignore; then
  printf '\n# Local agent working notes (never committed)\nAGENTS.md\nCLAUDE.md\nPROGRESS.md\n.claude/\n' >> .gitignore
fi

if [ -e .git ]; then
  git rm -r --cached --quiet --ignore-unmatch AGENTS.md CLAUDE.md PROGRESS.md .claude setup.ps1 setup.sh
  url=$(git remote get-url origin 2>/dev/null || true)
  base=${url%.git}
  if [ "${base##*/}" = project-template ]; then
    git remote set-url origin "${base%/*}/$repo.git"
    echo "origin is now $(git remote get-url origin). Create that repo if it doesn't exist yet."
  fi
fi

echo "Set up '$name'. Commit the changes, then start an agent: it fills the remaining placeholders in AGENTS.md."
rm -f setup.ps1 setup.sh
