#!/usr/bin/env bash
set -euo pipefail
failed=0
for dir in lesson[0-9][0-9]-*; do
  for file in README.md EXERCISES.md SOLUTIONS.md Makefile; do
    if [[ ! -f "$dir/$file" ]]; then
      echo "missing: $dir/$file" >&2
      failed=1
    fi
  done
done
exit "$failed"
