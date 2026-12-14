#!/usr/bin/env bash
# Dogfood: serve FootPrint SPA via petalTongue (NUCLEUS render primal).
# With --spa + --docroot, `/` is FootPrint index (not the PT dashboard).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# Prefer SPA-patched binary; fall back to plasmidBin petaltongue.
PT="${PETALTONGUE_BIN:-$ROOT/../../infra/plasmidBin/primals/x86_64-unknown-linux-musl/petaltongue-spa}"
if [[ ! -x "$PT" ]]; then
  PT="$ROOT/../../infra/plasmidBin/primals/x86_64-unknown-linux-musl/petaltongue"
fi
# Vite base is /footprint/ — nest built client so UniBin serves real JS/CSS (not SPA HTML).
CLIENT="$ROOT/dist/client"
DOC="$ROOT/dist/petal-docroot"
PORT="${FOOTPRINT_PT_PORT:-8096}"

if [[ ! -f "$CLIENT/index.html" ]]; then
  echo "building FootPrint…"
  (cd "$ROOT" && npm run build)
fi
rm -rf "$DOC"
mkdir -p "$DOC/footprint"
cp -a "$CLIENT/." "$DOC/footprint/"
mkdir -p "$DOC/footprint/data/reality"
cp -a "$ROOT/public/data/reality/." "$DOC/footprint/data/reality/" 2>/dev/null || true
printf '%s\n' '<!DOCTYPE html><meta http-equiv="refresh" content="0;url=/footprint/"><a href="/footprint/">FootPrint</a>' >"$DOC/index.html"

# API peel: empty = same-origin /api/* (dromedary footprint.primals.eco → :3002).
# Only set FOOTPRINT_API_ORIGIN for direct :8096 dogfood without a reverse proxy.
API_ORIGIN="${FOOTPRINT_API_ORIGIN:-}"
# strip any stale absolute meta so WAN browsers never hit 127.0.0.1
if [[ -f "$DOC/footprint/index.html" ]]; then
  sed -i '/<meta name="footprint-api"/d' "$DOC/footprint/index.html"
fi
if [[ -n "$API_ORIGIN" && -f "$DOC/footprint/index.html" ]]; then
  sed -i "s|<head>|<head>\n  <meta name=\"footprint-api\" content=\"${API_ORIGIN}\" />|" "$DOC/footprint/index.html"
fi

echo "petalTongue → FootPrint SPA  http://127.0.0.1:${PORT}/footprint/"
echo "  API peel (meta) → ${API_ORIGIN}"
exec "$PT" --family-id gaia-pi-footprint web --bind "127.0.0.1:${PORT}" --docroot "$DOC" --spa --static-only --allowed-origins '*'
