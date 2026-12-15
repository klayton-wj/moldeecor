"use client";
import { Suspense, useCallback, useEffect, useMemo, useState } from "react";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import { StoreHeader } from "@/components/store/store-header";
import { StoreFooter, WhatsAppFloat } from "@/components/store/store-footer";
import { ProductGrid } from "@/components/store/featured-products";
import { useProductFilters } from "@/components/store/product-filters";
import { EMPTY_FILTERS, filtersFromParams, filtersToQuery, type Filters } from "@/lib/filters";
import { CATEGORY_ALIASES, fetchCategories, DEMO_CATEGORIES, type Category } from "@/lib/catalog";
import { cn } from "@/lib/utils";

function Lista() {
  const params = useSearchParams();
  const raw = params.get("categoria") ?? undefined;
  const categoria = raw ? CATEGORY_ALIASES[raw] ?? raw : undefined;
  const q = params.get("q") ?? undefined;
  const router = useRouter();
  const filters = useMemo(() => filtersFromParams(new URLSearchParams(params.toString())), [params]);
  const pintadas = filters.painted;
  const [total, setTotal] = useState<number | null>(null);
  const setFilters = useCallback((f: Filters) => {
    router.replace(`/produtos/${filtersToQuery(new URLSearchParams(params.toString()), f)}`, { scroll: false });
  }, [router, params]);
  const ui = useProductFilters({ value: filters, onChange: setFilters, total });
  const [cats, setCats] = useState<Category[]>(DEMO_CATEGORIES);
  useEffect(() => { fetchCategories().then(setCats); }, []);
  const current = cats.find((c) => c.slug === categoria);

  return (
    <main className="mx-auto max-w-7xl px-5 py-10">
      <nav aria-label="Você está em" className="text-sm text-tinta-soft"><Link href="/" className="hover:underline">Início</Link> / {current?.name ?? "Produtos"}</nav>
      <h1 className="mt-2 text-4xl sm:text-5xl">{q ? `Resultados para "${q}"` : current?.name ?? (pintadas ? "Peças que também saem pintadas" : "Todos os produtos")}</h1>
      <ul className="no-scrollbar -mx-5 mt-6 flex gap-2 overflow-x-auto px-5 pb-1">
        <li><Link href={`/produtos/${filtersToQuery(new URLSearchParams(), filters)}`} className={cn("block whitespace-nowrap rounded-full px-4 py-2 font-bold", !categoria ? "bg-tinta text-white" : "bg-nuvem hover:bg-elefante-100")}>Todos</Link></li>
        {cats.map((c) => (
          <li key={c.id}><Link href={`/produtos/${filtersToQuery(new URLSearchParams({ categoria: c.slug }), filters)}`} className={cn("block whitespace-nowrap rounded-full px-4 py-2 font-bold", categoria === c.slug ? "bg-tinta text-white" : "bg-nuvem hover:bg-elefante-100")}>{c.name}</Link></li>
        ))}
      </ul>
      {pintadas && <p className="mt-4 max-w-2xl text-tinta-soft">As fotos mostram a peça crua. Escolha o acabamento <strong>Pintada à mão</strong> na página da peça: sai nas cores tradicionais da imagem, em até 7 dias úteis.</p>}
      <div className="mt-8 grid gap-8 lg:grid-cols-[15rem_minmax(0,1fr)]">
        {ui.sidebar}
        <div className="flex min-w-0 flex-col gap-6">
          {ui.toolbar}
          <ProductGrid categorySlug={categoria} q={q} filters={filters} onTotal={setTotal} onClearFilters={() => setFilters({ ...EMPTY_FILTERS, sort: filters.sort })} />
        </div>
      </div>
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
