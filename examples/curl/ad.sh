#!/usr/bin/env bash
# Autovia Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/autovia/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.autovia.sk/detail/skoda-superb-combi-20-tdi-scr-joy-4x4-dsg/AmhIjuDVXyR
