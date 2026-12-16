// Vivanuncios Ad API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node ad.mjs

const params = new URLSearchParams({
  "query": "https://www.vivanuncios.com.mx/a-venta-casa-en-condominio/condominio-fuentes-del-lago/casa-en-condominio-en-condominio-fuentes-del-lago/151361871",
});

const response = await fetch(`https://api.piloterr.com/v2/vivanuncios/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
