#!/usr/bin/env bash
# Checks to run before opening or updating a PR.
set -euo pipefail
cd "$(dirname "$0")/.."

# Astro refuses to build on older Node 22 releases. Put the newest one nvm has
# for .nvmrc first on PATH, since a long-lived shell can still have an older one.
if [ -s "${NVM_DIR:-$HOME/.nvm}/nvm.sh" ]; then
  node_bin="$(set +eu; . "${NVM_DIR:-$HOME/.nvm}/nvm.sh" --no-use; nvm which --silent)" || true
  if [ -x "$node_bin" ]; then export PATH="$(dirname "$node_bin"):$PATH"; fi
fi

pnpm lint
pnpm build
