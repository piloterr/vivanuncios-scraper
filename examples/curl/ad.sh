#!/usr/bin/env bash
# Vivanuncios Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/vivanuncios/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.vivanuncios.com.mx/a-venta-casa-en-condominio/condominio-fuentes-del-lago/casa-en-condominio-en-condominio-fuentes-del-lago/151361871
