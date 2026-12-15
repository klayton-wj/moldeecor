// Filtros da lista de produtos (tamanho, preço, acabamento e ordem). Tudo no navegador,
// sobre a lista que já veio do catálogo; os valores ficam na URL (?tam=&preco=&acab=&ordem=).
import { hasPainted, minPrice, type Product } from "./catalog";

export type Range = { id: string; label: string; min: number; max: number };

/** Faixas de tamanho pela maior medida da peça, em cm. */
export const SIZE_RANGES: Range[] = [
  { id: "ate15", label: "Até 15 cm", min: 0, max: 15 },
  { id: "16a25", label: "16 a 25 cm", min: 15.01, max: 25 },
  { id: "26a35", label: "26 a 35 cm", min: 25.01, max: 35 },
  { id: "36a45", label: "36 a 45 cm", min: 35.01, max: 45 },
  { id: "acima45", label: "Acima de 45 cm", min: 45.01, max: Infinity },
];

/** Faixas de preço pelo menor preço da peça (a crua), em centavos. */
export const PRICE_RANGES: Range[] = [
  { id: "ate10", label: "Até R$ 10", min: 0, max: 1000 },
  { id: "10a20", label: "R$ 10 a 20", min: 1001, max: 2000 },
  { id: "20a40", label: "R$ 20 a 40", min: 2001, max: 4000 },
  { id: "40a80", label: "R$ 40 a 80", min: 4001, max: 8000 },
  { id: "acima80", label: "Acima de R$ 80", min: 8001, max: Infinity },
];

export const SORTS = [
  { id: "", label: "Mais relevantes" },
  { id: "menor-preco", label: "Menor preço" },
  { id: "maior-preco", label: "Maior preço" },
  { id: "menor", label: "Menores peças" },
  { id: "maior", label: "Maiores peças" },
  { id: "nome", label: "Nome (A a Z)" },
] as const;

export type Filters = { sizes: string[]; prices: string[]; painted: boolean; sort: string };
export const EMPTY_FILTERS: Filters = { sizes: [], prices: [], painted: false, sort: "" };

/** Maior medida da peça em cm, lida de "28 x 17 cm". Sem medida: null. */
export function pieceSize(p: Pick<Product, "dimensions">): number | null {
  const nums = (p.dimensions ?? "").match(/\d+(?:[.,]\d+)?/g);
  if (!nums?.length) return null;
  return Math.max(...nums.map((n) => Number(n.replace(",", "."))));
}

const inAny = (value: number | null, ids: string[], ranges: Range[]) =>
  !ids.length || (value !== null && ranges.some((r) => ids.includes(r.id) && value >= r.min && value <= r.max));

export function applyFilters(list: Product[], f: Filters): Product[] {
  const out = list.filter((p) =>
    inAny(pieceSize(p), f.sizes, SIZE_RANGES) &&
    inAny(minPrice(p), f.prices, PRICE_RANGES) &&
    (!f.painted || hasPainted(p)));
  const size = (p: Product) => pieceSize(p) ?? 0;
  switch (f.sort) {
    case "menor-preco": return out.sort((a, b) => minPrice(a) - minPrice(b));
    case "maior-preco": return out.sort((a, b) => minPrice(b) - minPrice(a));
    case "menor": return out.sort((a, b) => size(a) - size(b));
    case "maior": return out.sort((a, b) => size(b) - size(a));
    case "nome": return out.sort((a, b) => a.name.localeCompare(b.name, "pt-BR"));
    default: return out;
  }
}

/** Lê os filtros da URL. */
export function filtersFromParams(params: URLSearchParams): Filters {
  const list = (k: string) => (params.get(k) ?? "").split(",").filter(Boolean);
  return {
    sizes: list("tam").filter((id) => SIZE_RANGES.some((r) => r.id === id)),
    prices: list("preco").filter((id) => PRICE_RANGES.some((r) => r.id === id)),
    painted: params.get("pintadas") === "1",
    sort: SORTS.some((s) => s.id === params.get("ordem")) ? params.get("ordem")! : "",
  };
}

/** Escreve os filtros na URL, mantendo categoria e busca. */
export function filtersToQuery(base: URLSearchParams, f: Filters): string {
  const q = new URLSearchParams(base);
  const set = (k: string, v: string) => (v ? q.set(k, v) : q.delete(k));
  set("tam", f.sizes.join(","));
  set("preco", f.prices.join(","));
  set("pintadas", f.painted ? "1" : "");
  set("ordem", f.sort);
  const s = q.toString();
  return s ? `?${s}` : "";
}

export const activeCount = (f: Filters) => f.sizes.length + f.prices.length + (f.painted ? 1 : 0);
