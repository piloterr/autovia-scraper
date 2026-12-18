#!/usr/bin/env bash
# Autovia Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/autovia/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.autovia.sk/detail/citroen-c5-aircross-hybrid-145-e-dct6-plus/AmYLuIAovAw
