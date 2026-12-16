"use client";
import { Suspense, useEffect } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import { StoreHeader } from "@/components/store/store-header";
import { StoreFooter, WhatsAppFloat } from "@/components/store/store-footer";
import { CatalogView } from "@/components/store/catalog-view";
import { filtersFromParams } from "@/lib/filters";
import { CATEGORY_ALIASES } from "@/lib/catalog";
import { sectionHref } from "@/lib/seo";

/** Todas as peças e a busca. Seções têm página própria (/categoria/<slug>/); links antigos com ?categoria= vão para lá. */
function Lista() {
  const params = useSearchParams();
  const router = useRouter();
  const raw = params.get("categoria");
  const q = params.get("q") ?? undefined;
  const pintadas = filtersFromParams(new URLSearchParams(params.toString())).painted;

  useEffect(() => {
    if (!raw) return;
    const rest = new URLSearchParams(params.toString());
    rest.delete("categoria");
    const qs = rest.toString();
    router.replace(`${sectionHref(CATEGORY_ALIASES[raw] ?? raw)}${qs ? `?${qs}` : ""}`);
  }, [raw, params, router]);

  return (
    <main className="mx-auto max-w-7xl px-5 py-10">
      <nav aria-label="Você está em" className="text-sm text-tinta-soft"><Link href="/" className="hover:underline">Início</Link> / Produtos</nav>
      <h1 className="mt-2 text-4xl sm:text-5xl">{q ? `Resultados para "${q}"` : pintadas ? "Peças que também saem pintadas" : "Todas as peças de gesso"}</h1>
      {pintadas && <p className="mt-4 max-w-2xl text-tinta-soft">As fotos mostram a peça crua. Escolha o acabamento <strong>Pintada à mão</strong> na página da peça: sai nas cores tradicionais da imagem, em até 7 dias úteis.</p>}
      {!raw && <CatalogView basePath="/produtos/" q={q} />}
    </main>
  );
}

export default function ProdutosPage() {
  return (
    <>
      <StoreHeader />
      <Suspense><Lista /></Suspense>
      <StoreFooter />
      <WhatsAppFloat />
    </>
  );
}
