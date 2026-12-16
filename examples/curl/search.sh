#!/usr/bin/env bash
# Vivanuncios Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/vivanuncios/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.vivanuncios.com.mx/s-venta-inmuebles/aguascalientes/v1c1097l1000p1
