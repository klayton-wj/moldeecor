import { describe, expect, test } from "vitest";
import { applyFilters, EMPTY_FILTERS, filtersFromParams, filtersToQuery, pieceSize } from "./filters";
import type { Product } from "./catalog";

const make = (id: string, dims: string | null, price: number, painted = false): Product => ({
  id, name: id, slug: id, description: null, images: [], is_customizable: false, customization_schema: [], production_days: 0,
  sold_retail: true, featured: false, category_id: null, dimensions: dims,
  product_variants: [
    { id: id + "-c", sku: id, name: "Crua", attributes: { acabamento: "Cru" }, retail_price_cents: price, compare_at_price_cents: null, active: true, sort_order: 0 },
    ...(painted ? [{ id: id + "-p", sku: id + "-P", name: "Pintada", attributes: { acabamento: "Pintada" }, retail_price_cents: price * 5, compare_at_price_cents: null, active: true, sort_order: 1 }] : []),
  ],
});

const list = [make("pequena", "12 x 6 cm", 800), make("media", "28 x 17 cm", 1560, true), make("deitada", "15 x 60 cm", 3900), make("sem-medida", null, 2500)];

describe("filtros da lista de produtos", () => {
  test("lê a maior medida da peça", () => {
    expect(pieceSize({ dimensions: "15 x 60 cm" })).toBe(60);
    expect(pieceSize({ dimensions: "22,5 x 10 cm" })).toBe(22.5);
    expect(pieceSize({ dimensions: null })).toBeNull();
  });

  test("filtra por tamanho e deixa de fora peça sem medida", () => {
    const out = applyFilters(list, { ...EMPTY_FILTERS, sizes: ["ate15", "26a35"] });
    expect(out.map((p) => p.id)).toEqual(["pequena", "media"]);
  });

  test("filtra por faixa de preço da peça crua", () => {
    expect(applyFilters(list, { ...EMPTY_FILTERS, prices: ["10a20"] }).map((p) => p.id)).toEqual(["media"]);
  });

  test("mostra só as que também saem pintadas", () => {
    expect(applyFilters(list, { ...EMPTY_FILTERS, painted: true }).map((p) => p.id)).toEqual(["media"]);
  });

  test("ordena por preço e por tamanho sem mudar a lista original", () => {
    expect(applyFilters(list, { ...EMPTY_FILTERS, sort: "maior-preco" })[0].id).toBe("deitada");
    expect(applyFilters(list, { ...EMPTY_FILTERS, sort: "menor" }).map((p) => p.id)[1]).toBe("pequena");
    expect(list[0].id).toBe("pequena");
  });

  test("ida e volta pela URL mantém a categoria", () => {
    const base = new URLSearchParams("categoria=animais");
    const q = filtersToQuery(base, { sizes: ["16a25"], prices: [], painted: true, sort: "menor-preco" });
    expect(q).toBe("?categoria=animais&tam=16a25&pintadas=1&ordem=menor-preco");
    expect(filtersFromParams(new URLSearchParams(q))).toEqual({ sizes: ["16a25"], prices: [], painted: true, sort: "menor-preco" });
    expect(filtersFromParams(new URLSearchParams("tam=xx&ordem=hack")).sizes).toEqual([]);
  });
});
