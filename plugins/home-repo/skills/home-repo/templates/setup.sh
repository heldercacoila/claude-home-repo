#!/usr/bin/env sh
# Clones every repository listed in repos.txt that is not in the workspace yet.
# Safe to run again: existing clones are left alone.
set -eu
root=$(cd "$(dirname "$0")" && pwd)

tr -d '\r' < "$root/repos.txt" | while IFS='|' read -r folder alias remote base || [ -n "${folder:-}" ]; do
  folder=$(printf '%s' "$folder" | xargs)
  case "$folder" in ''|'#'*) continue ;; esac
  remote=$(printf '%s' "$remote" | xargs)
  [ -d "$root/$folder/.git" ] && continue
  echo "Cloning $folder"
  git clone "$remote" "$root/$folder"
done
