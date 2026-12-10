#!/usr/bin/env bash
# Runs one prompt through Claude Code headless in a throwaway folder and copies
# back the files it wrote.
#
#   with     this skill is installed as a project skill
#   without  stock Claude Code
#
# Both leave out user settings, plugins, MCP servers and CLAUDE.md files, so the
# skill is the only difference between them. Built-in skills stay on in both.
#
# Usage: run.sh <with|without> <prompt-file> <out-dir> [input]
#   input is an HTML file, copied into the folder as index.html, or a folder,
#   whose contents are copied into the folder as they are.
#   MODEL picks the model (default claude-opus-5-5); LOG saves the transcript.
set -euo pipefail

variant=$1 prompt=$(cat "$2") out=$3 input=${4:-}
root=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

if [[ $variant == with ]]; then
  mkdir -p "$work/.claude/skills/ui-design"
  cp -R "$root/SKILL.md" "$root/references" "$work/.claude/skills/ui-design/"
fi
if [[ -d $input ]]; then cp -R "$input"/. "$work"/
elif [[ -n $input ]]; then cp "$input" "$work/index.html"
fi

(cd "$work" && claude -p "$prompt" \
  --model "${MODEL:-claude-opus-5-5}" \
  --setting-sources project --strict-mcp-config --no-session-persistence \
  --permission-mode acceptEdits --allowedTools "Read,Write,Edit,Glob,Grep,Skill,Bash(npx -y playwright screenshot:*)" \
  --output-format stream-json --verbose) > "${LOG:-/dev/null}"

# An input the run left untouched is not output.
[[ -f $input ]] && cmp -s "$input" "$work/index.html" && rm "$work/index.html"
mkdir -p "$out"
cp -R "$work"/* "$out"/
