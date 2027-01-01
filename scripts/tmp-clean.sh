#!/usr/bin/env bash
set -euo pipefail
cfg="$1"
days=$(awk -F= '/max_days/ {gsub(/[[:space:]]/, "", $2); print $2}' "$cfg")
target=$(awk -F= '/tmp_dir/ {gsub(/[[:space:]"]/, "", $2); print $2}' "$cfg")
before=$(mktemp)
after=$(mktemp)
find "$target" -maxdepth 1 -type f | sort > "$before"
find "$target" -maxdepth 1 -type f -mtime "-$days" | sort > "$after"
stdbuf -oL diff -u "$before" "$after" || true