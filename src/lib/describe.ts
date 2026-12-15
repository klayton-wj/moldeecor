// Descrição completa da peça no catálogo de reserva (sem banco): o 1º parágrafo é de cada peça
// (src/lib/catalogo-descricoes.json, carregado só na página da peça) e o resto é fixo
// (src/lib/descricao-fixa.json). Os dois são gerados por scripts/montar-catalogo.py.
import FIXOS from "./descricao-fixa.json";
import { hasPainted, type Product } from "./catalog";

export function fullDescription(p: Product, first: string | undefined): string {
  const intro = first ?? p.description ?? "";
  return [intro, hasPainted(p) ? FIXOS.acabamento_pintada : FIXOS.acabamento_crua, FIXOS.dica, FIXOS.fabrica, FIXOS.atacado].join("\n\n");
}

export function seoDescription(p: Product): string {
  return `${p.name} em gesso${p.dimensions ? ` (${p.dimensions})` : ""}, crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.`.slice(0, 158);
}

/** Junta a descrição completa a uma peça do catálogo de reserva (carrega o arquivo de descrições sob demanda). */
export async function withDescription(p: Product): Promise<Product> {
  const { default: D } = await import("./catalogo-descricoes.json");
  return { ...p, description: fullDescription(p, (D as Record<string, string>)[p.slug]), seo_description: seoDescription(p) };
}
