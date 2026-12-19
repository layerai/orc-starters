#!/usr/bin/env bash
# Packs each template as <name>.tar.gz in the directory given (default: dist),
# its files at the archive's root, so it unpacks into the current directory:
#
#   curl -fsSL https://github.com/layerai/orc-starters/releases/latest/download/<name>.tar.gz | tar -xz -C <dir>
#
# The release workflow attaches them to every release.
set -euo pipefail

out="${1:-dist}"
mkdir -p "$out"

for template in templates/*/; do
  name=$(basename "$template")
  # COPYFILE_DISABLE keeps macOS's ._ metadata files out of a local run.
  COPYFILE_DISABLE=1 tar -C "$template" -czf "$out/$name.tar.gz" .
  echo "$out/$name.tar.gz"
done
