// Baixa o catálogo do site antigo (WooCommerce da Central do Gesso) para data/catalogo-antigo.json.
// Roda no GitHub Actions (workflow "Importar catálogo antigo"). Só lê páginas públicas.
import { writeFile, mkdir } from "node:fs/promises";

const SITE = "https://centraldogessoartesanatos.com.br";
const UA = { "user-agent": "MoldeECor-catalogo/1.0 (+github actions)" };
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

async function get(url, json = false) {
  for (let i = 0; i < 4; i++) {
    try {
      const r = await fetch(url, { headers: UA });
      if (r.ok) return json ? r.json() : r.text();
      if (r.status === 404 || r.status === 400) return null;
    } catch {}
    await sleep(1500 * (i + 1));
  }
  return null;
}

async function viaStoreApi() {
  const all = [];
  for (let page = 1; page < 60; page++) {
    const data = await get(`${SITE}/wp-json/wc/store/v1/products?per_page=100&page=${page}`, true);
    if (!Array.isArray(data)) return page === 1 ? null : all;
    if (!data.length) break;
    for (const p of data) {
      const minor = p.prices?.currency_minor_unit ?? 2;
      const cents = (v) => (v ? Math.round(Number(v) * 10 ** (2 - minor)) : null);
      all.push({
        id: p.id, name: p.name, slug: p.slug, url: p.permalink, sku: p.sku || null,
        price_cents: cents(p.prices?.price), regular_cents: cents(p.prices?.regular_price),
        categories: (p.categories || []).map((c) => ({ name: c.name, slug: c.slug })),
        images: (p.images || []).map((i) => i.src),
        description: p.description || "", short_description: p.short_description || "",
        in_stock: p.is_in_stock ?? true,
      });
    }
    console.log(`API página ${page}: ${data.length}`);
    await sleep(400);
  }
  return all;
}

// Plano B: páginas de categoria + página de cada produto
const decode = (s) => s.replace(/&#8217;|&#039;/g, "'").replace(/&#215;|&times;/g, "x").replace(/&amp;/g, "&").replace(/&#8211;/g, "-").replace(/&nbsp;/g, " ").replace(/<[^>]+>/g, "").trim();
async function viaHtml() {
  const home = await get(`${SITE}/shop/`);
  const cats = [...new Set([...(home || "").matchAll(/product-category\/([a-z0-9-]+)\//g)].map((m) => m[1]))];
  const urls = new Map();
  for (const c of cats) {
    for (let page = 1; page < 40; page++) {
      const html = await get(`${SITE}/product-category/${c}/${page > 1 ? `page/${page}/` : ""}`);
      if (!html) break;
      const found = [...html.matchAll(/href="(https:\/\/centraldogessoartesanatos\.com\.br\/product\/[^"#?]+)"/g)].map((m) => m[1]);
      if (!found.length) break;
      for (const u of found) { if (!urls.has(u)) urls.set(u, new Set()); urls.get(u).add(c); }
      console.log(`${c} p${page}: ${found.length}`);
      await sleep(300);
    }
  }
  const out = [];
  const list = [...urls.entries()];
  for (let i = 0; i < list.length; i += 6) {
    await Promise.all(list.slice(i, i + 6).map(async ([url, cs]) => {
      const html = await get(url);
      if (!html) return;
      const name = decode((html.match(/<h1[^>]*product_title[^>]*>([\s\S]*?)<\/h1>/) || [])[1] || "");
      const priceTxt = (html.match(/<p class="price">([\s\S]*?)<\/p>/) || [])[1] || "";
      const nums = [...priceTxt.matchAll(/([\d.]+,\d{2})/g)].map((m) => Math.round(Number(m[1].replace(/\./g, "").replace(",", ".")) * 100));
      const images = [...new Set([...html.matchAll(/data-large_image="([^"]+)"/g)].map((m) => m[1]))];
      const desc = (html.match(/id="tab-description"[^>]*>([\s\S]*?)<\/div>/) || [])[1] || "";
      out.push({ name, slug: url.split("/product/")[1].replace(/\/$/, ""), url, price_cents: nums.at(-1) ?? null, regular_cents: nums[0] ?? null,
        categories: [...cs].map((s) => ({ slug: s })), images, description: decode(desc) });
    }));
    console.log(`produtos ${Math.min(i + 6, list.length)}/${list.length}`);
  }
  return out;
}

const fromApi = await viaStoreApi();
const products = fromApi?.length ? fromApi : await viaHtml();
await mkdir("data", { recursive: true });
await writeFile("data/catalogo-antigo.json", JSON.stringify({ source: fromApi?.length ? "store-api" : "html", fetched_at: new Date().toISOString(), count: products.length, products }, null, 1));
console.log(`Total: ${products.length} (${fromApi?.length ? "Store API" : "HTML"})`);
