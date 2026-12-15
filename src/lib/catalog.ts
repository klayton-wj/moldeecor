// Leitura do catálogo público (RLS deixa anon ver só o que está ativo).
import CATALOGO from "./catalogo-demo.json";
import SECOES from "./secoes.json";
import { getSupabase, isSupabaseConfigured } from "./supabase/client";

export type Category = { id: string; name: string; slug: string; image_url: string | null; sort_order: number };
export type Variant = {
  id: string; sku: string; name: string; attributes: Record<string, string>;
  retail_price_cents: number; compare_at_price_cents: number | null; active: boolean; sort_order: number;
};
export type CustomField = { key: string; label: string; type: "text" | "select" | "date"; required?: boolean; max_length?: number; options?: string[] };
export type Product = {
  id: string; name: string; slug: string; description: string | null; images: string[];
  is_customizable: boolean; customization_schema: CustomField[]; production_days: number;
  sold_retail: boolean; featured: boolean; category_id: string | null;
  cutout_url?: string | null; // foto recortada (fundo transparente) para o efeito flutuante
  seo_title?: string | null; seo_description?: string | null; tags?: string[]; reference?: string | null; dimensions?: string | null;
  categories?: { name: string; slug: string } | null;
  product_variants: Variant[];
};
export type Banner = {
  id: string; title: string; subtitle: string | null; cta_label: string | null; cta_href: string | null;
  image_url: string | null; image_mobile_url: string | null; text_side: "left" | "right" | "center"; dark_text: boolean;
  side_image_url?: string | null; theme?: "azul" | "rosa" | "linho" | "branco";
};

const PRODUCT_SELECT =
  "id, name, slug, description, images, is_customizable, customization_schema, production_days, sold_retail, featured, category_id, cutout_url, seo_title, seo_description, tags, reference, dimensions, categories(name, slug), product_variants(id, sku, name, attributes, retail_price_cents, compare_at_price_cents, active, sort_order)";

/** Caminho no bucket "produtos" ou link completo -> URL pública. */
export function imageUrl(path: string | null | undefined): string | null {
  if (!path) return null;
  if (/^https?:\/\//.test(path)) return path;
  if (path.startsWith("/")) return `${process.env.NEXT_PUBLIC_BASE_PATH || ""}${path}`; // arquivo do próprio site (public/)
  const base = process.env.NEXT_PUBLIC_SUPABASE_URL;
  if (!base) return null;
  return `${base}/storage/v1/object/public/produtos/${path.replace(/^\/+/, "")}`;
}

export const productHref = (slug: string) => `/produto/${slug}/`;

export const minPrice = (p: Product) => {
  const prices = p.product_variants.filter((v) => v.active).map((v) => v.retail_price_cents);
  return prices.length ? Math.min(...prices) : 0;
};

// ---- Catálogo de reserva (mesmo de supabase/catalogo_moldeecor.sql) ----
// Usado quando o Supabase não responde, para o site nunca abrir vazio. Peças e fotos vêm do site antigo (+30% no preço).
/** Seções da loja, geradas por scripts/montar-catalogo.py a partir de scripts/secoes.py. */
export const DEMO_CATEGORIES: Category[] = (SECOES as [string, string, number][]).map(([slug, name, sort_order]) =>
  ({ id: `c-${slug}`, name, slug, image_url: null, sort_order }));
/** Endereços das seções do site antigo que ainda podem estar em links salvos. */
export const CATEGORY_ALIASES: Record<string, string> = { religioes: "catolicos", diversificado: "decoracao", diversificados: "decoracao", animados: "personagens" };
const v = (id: string, name: string, price: number, compare: number | null = null): Variant => ({ id, sku: id, name, attributes: {}, retail_price_cents: price, compare_at_price_cents: compare, active: true, sort_order: 0 });
const catOf = new Map(DEMO_CATEGORIES.map((c) => [c.slug, c]));
/** Linha compacta gerada por scripts/montar-catalogo.py:
 *  [slug, nome, medidas, ref, categoria, preço cru em centavos, lançamento, preço pintada (0 = só crua)]. */
type Row = [string, string, string, string, string, number, number, number];
export const DEMO_PRODUCTS: Product[] = (CATALOGO as Row[]).map(([slug, name, dims, ref, cat, price, launch, painted], i) => {
  const sku = ref ? `MC-${ref}` : `MC-${slug}`;
  const c = catOf.get(cat) ?? catOf.get("decoracao")!;
  return {
    id: `p${i + 1}`, name, slug, reference: ref || null, dimensions: dims || null,
    description: `${name} em gesso cru, feita na nossa fábrica em São Paulo e pronta para pintar.${dims ? ` Medidas (altura x largura): ${dims}.` : ""}\n\nQuer a peça já pintada? Combine as cores pelo WhatsApp.`,
    images: [`/produtos/${slug}.webp`], is_customizable: false, customization_schema: [], production_days: painted ? 7 : 0,
    sold_retail: true, featured: launch === 1, category_id: c.id, categories: { name: c.name, slug: c.slug },
    product_variants: [
      { ...v(sku, "Crua, para pintar", price), attributes: { acabamento: "Cru" } },
      ...(painted ? [{ ...v(`${sku}-PINT`, "Pintada à mão", painted), attributes: { acabamento: "Pintada" }, sort_order: 1 }] : []),
    ],
  };
});
/** Compara textos sem acento e sem maiúsculas (busca da loja). */
export const fold = (s: string) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
const B = (id: string, title: string, subtitle: string, cta_label: string, cta_href: string, side: string, theme: Banner["theme"]): Banner =>
  ({ id, title, subtitle, cta_label, cta_href, image_url: null, image_mobile_url: null, text_side: "left", dark_text: true, side_image_url: `/produtos/${side}.webp`, theme });
export const DEMO_BANNERS: Banner[] = [
  B("b1", "Do gesso cru à peça pintada", "Peças feitas na nossa fábrica em São Paulo. Compre cru para pintar e revender, ou pintado para decorar.", "Ver catálogo", "/produtos/", "nossa-senhora-de-nazare-28x17", "linho"),
  B("b2", "Atacado a partir de R$ 300", "Misture modelos e tamanhos no mesmo pedido. Preço de fábrica para lojas, artesãos e revendedores.", "Quero revender", "/revenda/", "pantera-correndo-p-10x36", "rosa"),
  B("b3", "Umbanda, santos e esotéricos", "Orixás, exus, ciganas, santos e deusas em vários tamanhos, prontos para pintar.", "Ver umbanda e candomblé", "/produtos/?categoria=umbanda-candomble", "cigana-43x18", "azul"),
];

export async function fetchCategories(): Promise<Category[]> {
  if (!isSupabaseConfigured) return DEMO_CATEGORIES;
  const { data, error } = await getSupabase().from("categories").select("id, name, slug, image_url, sort_order").eq("active", true).order("sort_order");
  if (error || !data?.length) return DEMO_CATEGORIES;
  return data as Category[];
}

export async function fetchBanners(): Promise<Banner[]> {
  if (!isSupabaseConfigured) return DEMO_BANNERS;
  const { data, error } = await getSupabase().from("banners").select("*").order("sort_order");
  if (error || !data?.length) return DEMO_BANNERS; // sem a migration 0005 ainda: usa os padrões
  return data as Banner[];
}

/** A peça também é vendida pintada à mão? */
export const hasPainted = (p: Product) => p.product_variants.some((v) => v.active && v.attributes?.acabamento === "Pintada");

export async function fetchProducts(opts: { featured?: boolean; categorySlug?: string; q?: string; painted?: boolean } = {}): Promise<Product[]> {
  const filterDemo = (list: Product[]) =>
    list.filter((p) =>
      (!opts.featured || p.featured) &&
      (!opts.painted || hasPainted(p)) &&
      (!opts.categorySlug || p.categories?.slug === opts.categorySlug) &&
      (!opts.q || fold(`${p.name} ${p.reference ?? ""}`).includes(fold(opts.q))));
  if (!isSupabaseConfigured) return filterDemo(DEMO_PRODUCTS);
  let query = getSupabase().from("products").select(PRODUCT_SELECT).eq("active", true).order("featured", { ascending: false }).order("name");
  if (opts.featured) query = query.eq("featured", true);
  if (opts.q) query = query.ilike("name", `%${opts.q}%`);
  const { data, error } = await query;
  if (error) return filterDemo(DEMO_PRODUCTS);
  let list = (data as unknown as Product[]) ?? [];
  if (opts.categorySlug) list = list.filter((p) => p.categories?.slug === opts.categorySlug);
  if (opts.painted) list = list.filter(hasPainted);
  return list.map((p) => ({ ...p, product_variants: [...p.product_variants].sort((a, b) => a.sort_order - b.sort_order) }));
}

export async function fetchProduct(slug: string): Promise<Product | null> {
  if (!isSupabaseConfigured) {
    const p = DEMO_PRODUCTS.find((x) => x.slug === slug);
    return p ? (await import("./describe")).withDescription(p) : null;
  }
  const { data } = await getSupabase().from("products").select(PRODUCT_SELECT).eq("slug", slug).eq("active", true).maybeSingle();
  if (!data) return null;
  const p = data as unknown as Product;
  return { ...p, product_variants: p.product_variants.filter((x) => x.active).sort((a, b) => a.sort_order - b.sort_order) };
}

/** Preços de atacado: o RLS só devolve linhas para revendedor aprovado. */
export async function fetchWholesalePrices(variantIds: string[]): Promise<Record<string, number>> {
  if (!isSupabaseConfigured || !variantIds.length) return {};
  const { data } = await getSupabase().from("wholesale_prices").select("variant_id, unit_price_cents").eq("min_qty", 1).in("variant_id", variantIds);
  return Object.fromEntries((data ?? []).map((r: { variant_id: string; unit_price_cents: number }) => [r.variant_id, r.unit_price_cents]));
}
