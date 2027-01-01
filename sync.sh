#!/usr/bin/env bash
# Replace the mirrored paths with what is on the main branch of frenck/spook.
# Prints the upstream commit it copied from.
set -euo pipefail

upstream="https://github.com/frenck/spook.git"
root="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# Shallow, blobless and sparse: never downloads the rest of the repository.
git clone --quiet --depth 1 --branch main --filter=blob:none --sparse "$upstream" "$tmp/spook"
git -C "$tmp/spook" sparse-checkout set .claude-plugin plugins

# Stop before touching anything if upstream moved the files.
for path in .claude-plugin/marketplace.json plugins/spook/.claude-plugin/plugin.json LICENSE.md; do
  if [[ ! -f "$tmp/spook/$path" ]]; then
    echo "Upstream no longer has $path; update sync.sh" >&2
    exit 1
  fi
done

for path in .claude-plugin plugins LICENSE.md; do
  rm -rf "${root:?}/$path"
  cp -R "$tmp/spook/$path" "$root/$path"
done

git -C "$tmp/spook" rev-parse HEAD
