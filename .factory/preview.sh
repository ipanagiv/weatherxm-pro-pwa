#!/usr/bin/env bash
# Build and serve the app for design review. Usage: PORT=4801 .factory/preview.sh
# Single-route app, served under the Vite base /weatherxm-pro-pwa/.
set -euo pipefail
cd "$(dirname "$0")/.."
PORT="${PORT:-4801}"
[ -d node_modules ] || npm ci
npm run build
exec npx vite preview --host 0.0.0.0 --port "$PORT" --strictPort
