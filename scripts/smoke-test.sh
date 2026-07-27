#!/usr/bin/env bash
set -euo pipefail
failed=0
while IFS= read -r exe; do
  case "$exe" in
    *segfault*|*overflow*|*race*|*buggy*|*deadlock*|*crash*) continue ;;
  esac
  if ! timeout 3 "$exe" >/dev/null 2>&1; then
    status=$?
    # goodbye intentionally returns 1.
    if [[ "$exe" == *goodbye* && $status -eq 1 ]]; then
      continue
    fi
    echo "smoke test failed: $exe (status $status)" >&2
    failed=1
  fi
done < <(find lesson* -type f -path '*/build/*' -perm -111 ! -name '*.so' | sort)
exit "$failed"
