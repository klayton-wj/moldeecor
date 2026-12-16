import Link from "next/link";
import { Factory, MapPin, Paintbrush, Truck } from "lucide-react";
import { StoreHeader } from "@/components/store/store-header";
import { StoreFooter, WhatsAppFloat } from "@/components/store/store-footer";
import { HeroCarousel } from "@/components/store/hero-carousel";
import { CategoryShelf, FeaturedShelf, PaintedShelf } from "@/components/home/shelf";
import { SectionTitle, Wave } from "@/components/home/wave";
import { BrandMark } from "@/components/layout/brand-mark";
import { DEMO_CATEGORIES, hasPainted } from "@/lib/catalog";
import { buildProducts } from "@/lib/catalog-build";
import { lookFor } from "@/lib/editorial";
import { cn } from "@/lib/utils";

const INSTAGRAM = "https://instagram.com/central_do_gesso062";

const TRUST = [
  { icon: Factory, title: "Fábrica própria", text: "Moldado por nós em São Paulo", tint: "bg-elefante-100 text-elefante-600" },
  { icon: Paintbrush, title: "Cru ou pintado", text: "Para pintar ou para decorar", tint: "bg-algodao-100 text-rosa" },
  { icon: Truck, title: "Todo o Brasil", text: "Embalado para chegar inteiro", tint: "bg-sol-100 text-[#9a6200]" },
  { icon: MapPin, title: "Retire na fábrica", text: "Jardim São Gabriel, combinando pelo WhatsApp", tint: "bg-lilas-100 text-lilas" },
];

/** Os dois jeitos de comprar: é a ideia do nome Molde & Cor. */
const WAYS = [
  {
    id: "cru",
    title: "Cru, para pintar",
    text: "A peça sai do molde, seca e vai para você em gesso branco. Ideal para quem pinta, dá aula de pintura ou revende peça artesanal.",
    points: ["Superfície lisa, pronta para a tinta", "Mais barato para revender pintado", "Atacado a partir de R$ 300, misturando modelos"],
    cta: { label: "Ver peças cruas", href: "/produtos/" },
    tone: "bg-white",
  },
  {
    id: "pintado",
    title: "Pintado, para decorar",
    text: "Quer a peça pronta? Várias imagens já têm a opção pintada à mão no site. Para outras peças ou cores, combine pelo WhatsApp.",
    points: ["Pintura feita à mão na fábrica", "Cores tradicionais de cada imagem", "Pronta em até 7 dias úteis"],
    cta: { label: "Ver peças pintadas", href: "/produtos/?pintadas=1" },
    tone: "bg-tinta text-white",
  },
] as const;

export default async function Home() {
  const all = (await buildProducts()).map((p) => ({ ...p, description: null, seo_description: null }));
  const launches = all.filter((p) => p.featured).slice(0, 16);
  const painted = all.filter(hasPainted).slice(0, 16);
  return (
    <>
      <StoreHeader />
      <main>
        {/* Destaques: carrossel + dois atalhos fixos */}
        <section className="mx-auto grid max-w-7xl gap-4 px-5 pt-5 lg:grid-cols-3" aria-label="Destaques">
          <HeroCarousel className="lg:col-span-2" />
          <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-1">
            <Link href="#cru-ou-pintado" className="group relative flex min-h-56 overflow-hidden rounded-[2rem] bg-algodao">
              <BrandMark size={170} className="absolute -right-6 top-1/2 -translate-y-1/2 rotate-6 transition-transform duration-500 group-hover:rotate-0" />
              <div className="relative flex w-3/5 flex-col justify-center gap-2 p-6">
                <h2 className="text-3xl leading-none">Cru ou pintado?</h2>
                <p className="font-semibold">Você escolhe como a peça sai da fábrica.</p>
                <span className="mt-1 font-extrabold text-rosa-escuro underline underline-offset-4">Ver as diferenças</span>
              </div>
            </Link>
            <Link href="/revenda/" className="group relative flex min-h-56 overflow-hidden rounded-[2rem] bg-tinta text-white">
              <div className="relative flex flex-col justify-center gap-2 p-6">
                <p className="w-fit rounded-full bg-sol px-3 py-1 text-sm font-black text-tinta">Para lojas e artesãos</p>
                <h2 className="text-3xl leading-none">Atacado a partir de R$&nbsp;300</h2>
                <span className="mt-1 font-extrabold text-sol underline underline-offset-4">Cadastrar minha loja</span>
              </div>
            </Link>
          </div>
        </section>

        {/* Título principal da página (o que a loja é, com as palavras que as pessoas buscam) */}
        <section className="mx-auto max-w-7xl px-5 pt-10" aria-labelledby="home-h1">
          <h1 id="home-h1" className="max-w-4xl text-3xl leading-tight sm:text-4xl">Artesanato em gesso direto da fábrica: peças para pintar, imagens e esculturas</h1>
          <p className="mt-3 max-w-3xl text-lg text-tinta-soft">
            Fábrica de peças de gesso em São Paulo com mais de 800 modelos: imagens de santos e de umbanda, budas, animais, personagens,
            vasos e colunas. Compre a peça crua para pintar e revender, ou já pintada à mão. Varejo e atacado a partir de R$ 300.
          </p>
        </section>

        {/* Selos de confiança */}
        <section aria-label="Por que comprar na Molde & Cor" className="mx-auto max-w-7xl px-5 pt-6">
          <ul className="grid grid-cols-2 gap-3 lg:grid-cols-4">
            {TRUST.map((t) => (
              <li key={t.title} className="flex min-w-0 flex-col items-start gap-2 rounded-3xl bg-white p-4 sm:flex-row sm:items-center sm:gap-3">
                <span className={cn("grid size-12 shrink-0 place-items-center rounded-2xl", t.tint)}><t.icon className="size-6" aria-hidden /></span>
                <span className="leading-tight"><strong className="block font-display text-lg">{t.title}</strong><span className="text-sm text-tinta-soft">{t.text}</span></span>
              </li>
            ))}
          </ul>
        </section>

        {/* Categorias */}
        <section className="mx-auto max-w-7xl px-5 pt-16" aria-labelledby="cat-h">
          <SectionTitle kicker="encontre rapidinho"><span id="cat-h">Compre por categoria</span></SectionTitle>
          <ul className="mt-8 grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-6">
            {DEMO_CATEGORIES.map((c, i) => {
              const look = lookFor(c.slug, i);
              return (
                <li key={c.slug}>
                  <Link href={`/categoria/${c.slug}/`} className={cn("group flex min-h-36 flex-col justify-between rounded-3xl p-5 transition-transform hover:-translate-y-1", look.tint)}>
                    <look.icon className={cn("size-9", look.ink)} aria-hidden />
                    <span className="font-display text-xl leading-tight">{c.name}</span>
                  </Link>
                </li>
              );
            })}
          </ul>
        </section>

        <FeaturedShelf initial={launches} />

        <PaintedShelf initial={painted} />

        {/* Cru ou pintado */}
        <section id="cru-ou-pintado" className="mt-16 scroll-mt-40 bg-nuvem" aria-labelledby="cru-h">
          <Wave />
          <div className="mx-auto max-w-7xl px-5 py-14">
            <div className="grid items-end gap-8 lg:grid-cols-[1fr_auto]">
              <SectionTitle kicker="o que quer dizer Molde & Cor"><span id="cru-h">Do gesso cru à peça pintada</span></SectionTitle>
              <BrandMark size={110} className="hidden lg:block" />
            </div>
            <ul className="mt-10 grid gap-5 md:grid-cols-2">
              {WAYS.map((w) => (
                <li key={w.id} className={cn("flex flex-col rounded-[2rem] p-7 sm:p-9", w.tone)}>
                  <h3 className="text-3xl sm:text-4xl">{w.title}</h3>
                  <p className={cn("mt-3 text-lg", w.id === "pintado" ? "text-white/85" : "text-tinta-soft")}>{w.text}</p>
                  <ul className="mt-6 grid gap-2.5">
                    {w.points.map((p, k) => (
                      <li key={p} className="flex items-center gap-3 font-semibold">
                        <span aria-hidden className={cn("size-3 shrink-0 rounded-full", ["bg-[#E4472F]", "bg-sol", "bg-menta"][k])} />{p}
                      </li>
                    ))}
                  </ul>
                  <Link href={w.cta.href} className={cn("mt-8 inline-flex min-h-13 w-fit items-center rounded-full px-7 text-lg font-extrabold",
                    w.id === "pintado" ? "bg-sol text-tinta hover:bg-white" : "bg-tinta text-white hover:bg-rosa")}>{w.cta.label}</Link>
                </li>
              ))}
            </ul>
          </div>
        </section>

        <CategoryShelf />

        {/* Revenda */}
        <section className="mt-16" aria-labelledby="revenda-h">
          <Wave />
          <div className="overflow-hidden bg-tinta text-white">
            <div className="mx-auto grid max-w-7xl items-center gap-10 px-5 py-14 lg:grid-cols-[1.1fr_1fr] [&>*]:min-w-0">
              <div>
                <p className="text-lg font-bold text-sol">para lojas, artesãos e revendedores</p>
                <h2 id="revenda-h" className="text-4xl text-white sm:text-5xl">Revenda Molde & Cor com preço de fábrica</h2>
                <ul className="mt-8 grid gap-3 sm:grid-cols-2">
                  {[["R$ 300", "pedido mínimo, misturando modelos"], ["CNPJ", "no cadastro da loja"], ["Atacado", "preços liberados após a aprovação"], ["Brasil", "enviamos para todo o país"]].map(([big, small]) => (
                    <li key={big} className="rounded-3xl bg-white/8 p-5"><strong className="block font-display text-3xl text-sol">{big}</strong><span className="text-white/80">{small}</span></li>
                  ))}
                </ul>
                <div className="mt-8 flex flex-wrap gap-3">
                  <Link href="/cadastro/" className="inline-flex min-h-13 items-center rounded-full bg-sol px-7 text-lg font-extrabold text-tinta hover:bg-white">Cadastrar minha loja</Link>
                  <Link href="/revenda/" className="inline-flex min-h-13 items-center rounded-full border-2 border-white/30 px-7 text-lg font-extrabold hover:border-white">Como funciona</Link>
                </div>
              </div>
              <div className="relative mx-auto grid w-full max-w-md place-items-center">
                <div className="absolute size-72 rounded-full bg-white/6 sm:size-96" aria-hidden />
                <BrandMark size={260} onDark className="relative" />
              </div>
            </div>
          </div>
        </section>

        {/* Instagram */}
        <section className="mx-auto max-w-7xl px-5 pt-14" aria-labelledby="insta-h">
          <div className="flex flex-wrap items-end justify-between gap-4 rounded-[2rem] bg-white p-7 sm:p-9">
            <SectionTitle kicker="bastidores e lançamentos"><span id="insta-h">Siga a fábrica no Instagram</span></SectionTitle>
            <a href={INSTAGRAM} target="_blank" rel="noreferrer" className="inline-flex min-h-13 items-center rounded-full bg-tinta px-7 font-extrabold text-white hover:bg-rosa">@central_do_gesso062</a>
          </div>
        </section>
      </main>
      <StoreFooter />
      <WhatsAppFloat />
    </>
  );
}
