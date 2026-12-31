#!/usr/bin/env bash
# Checks to run before opening or updating a PR.
set -euo pipefail
cd "$(dirname "$0")/.."

# Astro refuses to build on older Node 22 releases. Use the newest one nvm has
# for .nvmrc, since a long-lived shell can still have an older one on its PATH.
if [ -s "${NVM_DIR:-$HOME/.nvm}/nvm.sh" ]; then
  set +eu
  # shellcheck disable=SC1091
  . "${NVM_DIR:-$HOME/.nvm}/nvm.sh" --no-use
  nvm use --silent
  set -eu
fi

pnpm lint
pnpm build
