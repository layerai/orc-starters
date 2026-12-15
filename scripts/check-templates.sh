#!/usr/bin/env bash
# Validates and builds every template in a scratch copy, and checks that a
# second plan finds nothing left to do.
set -euo pipefail

status=0

for template in templates/*/; do
  name=$(basename "$template")
  work=$(mktemp -d)
  cp -R "$template". "$work"

  echo "== $name"
  if orc validate "$work" && orc build -y "$work" > /dev/null && grep -q "No changes" <<< "$(orc plan "$work")"; then
    echo "ok"
  else
    echo "::error::template $name does not validate and build cleanly"
    status=1
  fi
done

exit "$status"
