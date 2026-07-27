#!/usr/bin/env bash
set -u

failed=0

run_test() {
  local exe=$1
  shift

  timeout 3 "$exe" "$@" >/dev/null 2>&1
  local status=$?

  if (( status != 0 )); then
    echo "smoke test failed: $exe (status $status)" >&2
    failed=1
  fi
}

while IFS= read -r exe; do
  case "$exe" in
    *segfault*|*overflow*|*race*|*buggy*|*deadlock*|*crash*)
      continue
      ;;

    *goodbye*)
      timeout 3 "$exe" >/dev/null 2>&1
      status=$?

      if (( status != 1 )); then
        echo \
          "smoke test failed: $exe (expected status 1, got $status)" \
          >&2
        failed=1
      fi
      ;;

    lesson20-reverse-engineering/build/challenge-debug|\
    lesson20-reverse-engineering/build/challenge-stripped)
      run_test "$exe" swordfish
      ;;

    *)
      run_test "$exe"
      ;;
  esac
done < <(
  find lesson* \
    -type f \
    -path '*/build/*' \
    -perm -111 \
    ! -name '*.so' |
  sort
)

exit "$failed"