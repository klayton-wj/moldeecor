import type { Metadata } from "next";
import Link from "next/link";
import { StoreHeader } from "@/components/store/store-header";
import { StoreFooter, WhatsAppFloat } from "@/components/store/store-footer";
import { SITE_URL } from "@/lib/catalog-build";
import { sectionHref } from "@/lib/seo";

// Guia de conteúdo: traz quem busca "como pintar gesso" e leva para as peças cruas.
const URL = `${SITE_URL}/guia/como-pintar-pecas-de-gesso/`;
const TITLE = "Como Pintar Peças de Gesso: Passo a Passo para Iniciantes";
const DESCRIPTION = "Aprenda a pintar peças de gesso cru: materiais, preparo, seladora, tinta acrílica ou PVA, pátina, dourado e verniz. Dicas de quem fabrica artesanato em gesso.";

export const metadata: Metadata = {
  title: TITLE,
  description: DESCRIPTION,
  alternates: { canonical: URL },
  openGraph: { type: "article", title: TITLE, description: DESCRIPTION, url: URL },
};

const STEPS = [
  { t: "Limpe a peça", d: "Passe um pincel seco ou um pano macio para tirar o pó do gesso. Pó por baixo da tinta faz a pintura descascar." },
  { t: "Acerte as rebarbas", d: "Se houver alguma rebarba do molde, lixe de leve com lixa fina (granulação 220 ou mais). Vá com calma: o gesso é macio." },
  { t: "Passe a seladora", d: "Aplique uma demão de seladora acrílica ou de base para artesanato. Ela fecha os poros do gesso, a tinta rende mais e a cor fica uniforme. Espere secar bem." },
  { t: "Pinte a cor de fundo", d: "Use tinta acrílica fosca ou PVA para artesanato. Comece pelas áreas grandes, com pincel chato, em demãos finas. Duas demãos finas ficam melhores que uma grossa." },
  { t: "Faça os detalhes", d: "Com pincéis finos, pinte olhos, rostos, roupas e símbolos. Nas imagens religiosas, siga as cores tradicionais de cada santo ou entidade." },
  { t: "Dê o acabamento", d: "Para destacar o relevo, passe uma pátina (tinta mais escura diluída) e tire o excesso com pano. Para efeito dourado, use tinta metálica ou folha de ouro só nas partes altas." },
  { t: "Proteja com verniz", d: "Quando tudo estiver seco, aplique verniz acrílico (fosco, acetinado ou brilhante). Ele protege a pintura e facilita a limpeza da peça." },
];

const FAQ = [
  { q: "Qual a melhor tinta para pintar gesso?", a: "Tinta acrílica para artesanato ou tinta PVA, sempre depois de uma demão de seladora. Elas secam rápido, têm muitas cores e não atacam o gesso." },
  { q: "Precisa passar seladora antes de pintar o gesso?", a: "Sim. O gesso cru é poroso e chupa a tinta. A seladora deixa a cor uniforme, economiza tinta e evita manchas." },
  { q: "Peça de gesso pode ficar ao ar livre?", a: "Não é o ideal. O gesso é para uso interno, longe de umidade e chuva. Mesmo com verniz, a peça dura muito mais dentro de casa." },
  { q: "Dá para vender peças de gesso pintadas?", a: "Dá, e é um dos artesanatos que mais vendem: imagens religiosas, animais e personagens pintados têm boa procura em lojas, feiras e na internet. Comprar a peça crua no atacado deixa a margem maior." },
];

export default function GuiaPintarGesso() {
  const jsonLd = [
    {
      "@context": "https://schema.org", "@type": "Article", headline: TITLE, description: DESCRIPTION, url: URL, inLanguage: "pt-BR",
      author: { "@type": "Organization", name: "Molde & Cor" }, publisher: { "@type": "Organization", name: "Molde & Cor", logo: `${SITE_URL}/icon-512.png` },
    },
    {
      "@context": "https://schema.org", "@type": "FAQPage",
      mainEntity: FAQ.map((f) => ({ "@type": "Question", name: f.q, acceptedAnswer: { "@type": "Answer", text: f.a } })),
    },
  ];
  return (
    <>
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }} />
      <StoreHeader />
      <main className="mx-auto max-w-3xl px-5 py-10">
        <nav aria-label="Você está em" className="text-sm text-tinta-soft"><Link href="/" className="hover:underline">Início</Link> / Guia</nav>
        <h1 className="mt-2 text-4xl leading-tight sm:text-5xl">Como pintar peças de gesso</h1>
        <p className="mt-4 text-lg leading-relaxed text-tinta-soft">
          Pintar gesso é simples quando a peça é bem preparada. Este passo a passo serve para imagens religiosas, animais,
          personagens, vasos e qualquer peça de gesso cru, seja para decorar a casa ou para vender.
        </p>

        <h2 className="mt-10 text-3xl">Materiais</h2>
        <ul className="mt-3 list-disc space-y-1.5 pl-6 leading-relaxed text-tinta-soft">
          <li>Peça de gesso cru</li>
          <li>Pincel seco ou pano macio e lixa fina (220 ou mais)</li>
          <li>Seladora acrílica ou base para artesanato</li>
          <li>Tinta acrílica fosca ou PVA nas cores que você quiser</li>
          <li>Pincéis chatos para o fundo e pincéis finos para os detalhes</li>
          <li>Verniz acrílico (fosco, acetinado ou brilhante)</li>
        </ul>

        <h2 className="mt-10 text-3xl">Passo a passo</h2>
        <ol className="mt-4 flex flex-col gap-4">
          {STEPS.map((s, i) => (
            <li key={s.t} className="flex gap-4 rounded-2xl bg-white p-5">
              <span className="grid size-10 shrink-0 place-items-center rounded-full bg-tinta font-display text-lg text-white">{i + 1}</span>
              <div><h3 className="text-xl">{s.t}</h3><p className="mt-1 leading-relaxed text-tinta-soft">{s.d}</p></div>
            </li>
          ))}
        </ol>

        <h2 className="mt-10 text-3xl">Dúvidas comuns</h2>
        <div className="mt-4 flex flex-col gap-5">
          {FAQ.map((f) => (
            <div key={f.q}><h3 className="text-xl">{f.q}</h3><p className="mt-1 leading-relaxed text-tinta-soft">{f.a}</p></div>
          ))}
        </div>

        <section className="mt-12 rounded-3xl bg-tinta p-7 text-white">
          <h2 className="text-3xl text-white">Peças de gesso cru para pintar</h2>
          <p className="mt-2 text-white/85">Direto da fábrica em São Paulo, com mais de 800 modelos. Atacado a partir de R$ 300, misturando modelos.</p>
          <ul className="mt-5 flex flex-wrap gap-2">
            {[["catolicos", "Santos"], ["umbanda-candomble", "Umbanda e Candomblé"], ["animais", "Animais"], ["personagens", "Personagens"], ["budas-oriental", "Budas"], ["vasos-e-colunas", "Vasos e colunas"]].map(([slug, label]) => (
              <li key={slug}><Link href={sectionHref(slug)} className="block rounded-full bg-white/10 px-4 py-2 font-bold hover:bg-white/20">{label}</Link></li>
            ))}
          </ul>
        </section>
      </main>
      <StoreFooter />
      <WhatsAppFloat />
    </>
  );
}
