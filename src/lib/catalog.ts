// Leitura do catálogo público (RLS deixa anon ver só o que está ativo).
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
// Usado quando o Supabase não responde, para o site nunca abrir vazio. Sem fotos até a fábrica fotografar as peças.
export const DEMO_CATEGORIES: Category[] = [
  { id: "c1", name: "Religiões", slug: "religioes", image_url: null, sort_order: 1 },
  { id: "c2", name: "Animais", slug: "animais", image_url: null, sort_order: 2 },
  { id: "c3", name: "Etnias", slug: "etnias", image_url: null, sort_order: 3 },
  { id: "c4", name: "Animados", slug: "animados", image_url: null, sort_order: 4 },
  { id: "c5", name: "Vasos e Colunas", slug: "vasos-e-colunas", image_url: null, sort_order: 5 },
  { id: "c6", name: "Diversificado", slug: "diversificado", image_url: null, sort_order: 6 },
];
const v = (id: string, name: string, price: number, compare: number | null = null): Variant => ({ id, sku: id, name, attributes: {}, retail_price_cents: price, compare_at_price_cents: compare, active: true, sort_order: 0 });
const cat = (slug: string) => { const c = DEMO_CATEGORIES.find((x) => x.slug === slug)!; return { name: c.name, slug: c.slug }; };
const base = { is_customizable: false, customization_schema: [] as CustomField[], production_days: 0, sold_retail: true, featured: true, images: [] as string[] };
export const DEMO_PRODUCTS: Product[] = [
  { ...base, id: "p1", name: "Nossa Senhora de Nazaré", slug: "nossa-senhora-de-nazare", description: "Imagem de gesso de Nossa Senhora de Nazaré, crua e pronta para pintar. 28 x 17 cm.", dimensions: "28 x 17 cm", category_id: "c1", categories: cat("religioes"), product_variants: [v("MC-NSN-28", "Crua, para pintar", 1000)] },
  { ...base, id: "p2", name: "Deusa Hécate", slug: "deusa-hecate", description: "Imagem de gesso da deusa Hécate, crua e pronta para pintar. 22 x 10 cm.", dimensions: "22 x 10 cm", category_id: "c1", categories: cat("religioes"), product_variants: [v("MC-HEC-22", "Crua, para pintar", 800)] },
  { ...base, id: "p3", name: "Pantera P", slug: "pantera-p", description: "Pantera sentada em gesso, crua e pronta para pintar. 25 x 17 cm.", dimensions: "25 x 17 cm", category_id: "c2", categories: cat("animais"), product_variants: [v("MC-PAN-25", "Crua, para pintar", 1000)] },
  { ...base, id: "p4", name: "Pantera Correndo P", slug: "pantera-correndo-p", description: "Pantera correndo em gesso, crua e pronta para pintar. 10 x 36 cm.", dimensions: "10 x 36 cm", category_id: "c2", categories: cat("animais"), product_variants: [v("MC-PCR-36", "Crua, para pintar", 1500)] },
  { ...base, id: "p5", name: "Cigana", slug: "cigana", description: "Imagem de gesso de cigana, crua e pronta para pintar. 43 x 18 cm.", dimensions: "43 x 18 cm", category_id: "c3", categories: cat("etnias"), product_variants: [v("MC-CIG-43", "Crua, para pintar", 1200)] },
];
const B = (id: string, title: string, subtitle: string, cta_label: string, cta_href: string, theme: Banner["theme"]): Banner =>
  ({ id, title, subtitle, cta_label, cta_href, image_url: null, image_mobile_url: null, text_side: "left", dark_text: true, side_image_url: "/logo-moldeecor.svg", theme });
export const DEMO_BANNERS: Banner[] = [
  B("b1", "Do gesso cru à peça pintada", "Peças feitas na nossa fábrica em São Paulo. Compre cru para pintar e revender, ou pintado para decorar.", "Ver catálogo", "/produtos/", "linho"),
  B("b2", "Atacado a partir de R$ 300", "Misture modelos e tamanhos no mesmo pedido. Preço de fábrica para lojas, artesãos e revendedores.", "Quero revender", "/revenda/", "rosa"),
  B("b3", "Imagens religiosas e esotéricas", "Santos, deusas, ciganas e orixás em vários tamanhos, prontos para pintar.", "Ver religiões", "/produtos/?categoria=religioes", "azul"),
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

export async function fetchProducts(opts: { featured?: boolean; categorySlug?: string; q?: string } = {}): Promise<Product[]> {
  const filterDemo = (list: Product[]) =>
    list.filter((p) =>
      (!opts.categorySlug || p.categories?.slug === opts.categorySlug) &&
      (!opts.q || p.name.toLowerCase().includes(opts.q.toLowerCase())));
  if (!isSupabaseConfigured) return filterDemo(DEMO_PRODUCTS);
  let query = getSupabase().from("products").select(PRODUCT_SELECT).eq("active", true).order("featured", { ascending: false }).order("name");
  if (opts.featured) query = query.eq("featured", true);
  if (opts.q) query = query.ilike("name", `%${opts.q}%`);
  const { data, error } = await query;
  if (error) return filterDemo(DEMO_PRODUCTS);
  let list = (data as unknown as Product[]) ?? [];
  if (opts.categorySlug) list = list.filter((p) => p.categories?.slug === opts.categorySlug);
  return list.map((p) => ({ ...p, product_variants: [...p.product_variants].sort((a, b) => a.sort_order - b.sort_order) }));
}

export async function fetchProduct(slug: string): Promise<Product | null> {
  if (!isSupabaseConfigured) return DEMO_PRODUCTS.find((p) => p.slug === slug) ?? null;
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
