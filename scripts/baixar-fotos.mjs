// Baixa a foto de cada produto de data/catalogo.json, reduz para no máximo 900 px e salva em
// public/produtos/<slug>.webp. Roda no GitHub Actions (o site antigo não é acessível de outros lugares).
import { readFile, mkdir, access } from "node:fs/promises";
import sharp from "sharp";

const LIMIT = Number(process.env.LIMIT || 0);
const all = JSON.parse(await readFile("data/catalogo.json", "utf8"));
const list = LIMIT ? all.slice(0, LIMIT) : all;
let firstError = "";
await mkdir("public/produtos", { recursive: true });
let ok = 0, fail = [];
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

async function one(p) {
  const out = `public/produtos/${p.slug}.webp`;
  try { await access(out); ok++; return; } catch {}
  const src = p.images_src[0];
  if (!src) return fail.push(p.slug);
  for (let i = 0; i < 3; i++) {
    try {
      const r = await fetch(src, { headers: { "user-agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130 Safari/537.36", referer: "https://centraldogessoartesanatos.com.br/", accept: "image/avif,image/webp,image/png,image/*,*/*" } });
      if (!r.ok) throw new Error(String(r.status));
      const buf = Buffer.from(await r.arrayBuffer());
      await sharp(buf).rotate().resize({ width: 900, height: 900, fit: "inside", withoutEnlargement: true })
        .flatten({ background: "#ffffff" }).webp({ quality: 78 }).toFile(out);
      ok++; return;
    } catch (e) { firstError ||= `${src} -> ${e?.message ?? e}`; await sleep(1500 * (i + 1)); }
  }
  fail.push(p.slug);
}

for (let i = 0; i < list.length; i += 6) {
  await Promise.all(list.slice(i, i + 6).map(one));
  if (i % 60 === 0) console.log(`${Math.min(i + 6, list.length)}/${list.length}`);
}
console.log(`Fotos: ${ok} ok, ${fail.length} com erro`, fail.slice(0, 30));
if (firstError) console.log("Primeiro erro:", firstError);
