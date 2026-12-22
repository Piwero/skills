#!/usr/bin/env bash
# Shows the goal and the current objective of this repo in the status line.
#   statusline.sh          reads Claude Code's status line JSON on stdin
#   statusline.sh --path   prints the state file for the current directory

state_file() {
  local root
  # The common git directory is shared by subfolders and worktrees of a repo.
  root=$(git -C "$1" rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || root=$1
  root=${root%/.git}
  printf '%s/.fdd/%s/goal.md\n' "$HOME" "$(printf '%s' "${root#/}" | tr -c 'A-Za-z0-9._-' '-')"
}

if [ "$1" = "--path" ]; then
  state_file "$PWD"
  exit
fi

dir=$(tr -d '\n' | sed -n 's/.*"project_dir"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
file=$(state_file "${dir:-$PWD}")
[ -f "$file" ] || exit 0

awk '
  /^Goal: /    { goal = substr($0, 7) }
  /^- \[x\] /  { total++; closed++ }
  /^- \[ \] /  { total++; if (current == "") { current = substr($0, 7); n = total } }
  END {
    print "🎯 " goal
    if (current != "") print "▶ " n "/" total " " current
    else if (total)    print "✅ " closed "/" total " objectives closed"
  }
' "$file"
