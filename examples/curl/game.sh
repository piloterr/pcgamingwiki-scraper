#!/usr/bin/env bash
# PCGamingWiki Game API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./game.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/pcgamingwiki/game" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=Celeste
