#!/usr/bin/env bash
# Validates, builds, lints, tests and publishes every template in a scratch
# copy, and checks that a second plan finds nothing left to do.
#
# A template that declares plugins generates with them, such as ComfyUI on the
# user's machine, which CI does not have: it is installed, validated and
# planned, but not built.
set -euo pipefail

status=0

for template in templates/*/; do
  name=$(basename "$template")
  work=$(mktemp -d)
  cp -R "$template". "$work"

  echo "== $name"
  if grep -q '^plugins:' "$work/project.yaml"; then
    if ! orc init -y "$work" > /dev/null || ! orc validate "$work"; then
      echo "::error::template $name does not install and validate"
      status=1
    elif ! orc plan "$work" > /dev/null; then
      echo "::error::orc plan failed on template $name"
      status=1
    else
      echo "ok (validated and planned; it builds with its plugins)"
    fi
  elif ! orc validate "$work" || ! orc build -y "$work" > /dev/null; then
    echo "::error::template $name does not validate and build"
    status=1
  elif ! plan=$(orc plan "$work"); then
    echo "::error::orc plan failed on template $name"
    status=1
  elif ! grep -q "No changes" <<< "$plan"; then
    echo "::error::template $name still has changes after a build"
    echo "$plan"
    status=1
  elif ! orc lint "$work"; then
    echo "::error::template $name has lint errors"
    status=1
  elif ! orc test -y "$work"; then
    echo "::error::template $name fails its tests"
    status=1
  elif ! published=$(orc publish "$work"); then
    echo "$published"
    echo "::error::template $name does not publish"
    status=1
  elif ! orc report "$work" -o "$work/report.html" 2> /dev/null; then
    echo "::error::orc report failed on template $name"
    status=1
  else
    echo "ok"
  fi

  rm -rf "$work"
done

exit "$status"
