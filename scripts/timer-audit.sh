#!/usr/bin/env sh
trap 'exit 0' PIPE
rc=0
while IFS= read -r row; do
  case "$row" in
    *'"active":false'*) printf 'inactive timer: %s\n' "$row" >&2; rc=1 ;;
  esac
done
exit "$rc"