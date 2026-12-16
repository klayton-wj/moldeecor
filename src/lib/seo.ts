// Textos de SEO: título e "alt" de cada peça e a página de cada seção.
// Termos escolhidos pelo que as pessoas buscam: "peça de gesso", "imagem de gesso", "escultura de gesso",
// "gesso cru para pintar", "artesanato em gesso", "atacado". Nada de palavra repetida à toa (o Google pune).
import type { Product } from "./catalog";

/** Ex.: "Pantera P em Gesso 25 x 17 cm para Pintar" (o layout acrescenta "| Molde & Cor"). */
export function productTitle(p: Pick<Product, "name" | "dimensions">): string {
  const dims = p.dimensions ? ` ${p.dimensions}` : "";
  const full = `${p.name} em Gesso${dims} para Pintar`;
  return full.length <= 58 ? full : `${p.name} em Gesso${dims}`.slice(0, 58);
}

/** Texto alternativo da foto: o que ela mostra, com material e medida. */
export function productAlt(p: Pick<Product, "name" | "dimensions">): string {
  return `${p.name}, peça de gesso cru${p.dimensions ? ` de ${p.dimensions}` : ""}`;
}

export type SectionSeo = { title: string; description: string; intro: string; about: string[] };

/** Título, descrição e textos de cada seção (página /categoria/<slug>/). */
export const SECTION_SEO: Record<string, SectionSeo> = {
  catolicos: {
    title: "Imagens de Santos em Gesso para Pintar",
    description: "Imagens de santos e Nossa Senhora em gesso, direto da fábrica em São Paulo. Arte sacra crua para pintar ou pintada, no varejo e no atacado.",
    intro: "Imagens de Nossa Senhora, santos, anjos, Sagrada Família, crucifixos e arte sacra em gesso, feitas na nossa fábrica em São Paulo.",
    about: [
      "As imagens sacras em gesso são as preferidas de quem monta o oratório de casa, presenteia em batizados e casamentos ou pinta imagens para vender. Aqui você encontra Nossa Senhora Aparecida, de Fátima, das Graças, Desatadora dos Nós, São Jorge, São Miguel Arcanjo, Santo Antônio, São Francisco e muitas outras, em vários tamanhos.",
      "Todas saem cruas, em gesso branco, prontas para a sua pintura. Algumas também podem ser compradas já pintadas à mão. Para revender, o atacado começa em R$ 300, misturando modelos.",
    ],
  },
  "umbanda-candomble": {
    title: "Imagens de Umbanda e Candomblé em Gesso",
    description: "Imagens de orixás, exus, pombagiras, ciganas, caboclos e pretos velhos em gesso, direto da fábrica. Cruas para pintar ou pintadas, varejo e atacado.",
    intro: "Imagens de orixás, exus, pombagiras, ciganas, caboclos, pretos velhos, boiadeiros e malandros em gesso, feitas na nossa fábrica em São Paulo.",
    about: [
      "Temos Iemanjá, Oxum, Ogum, Xangô, Oxóssi, Iansã, Exu Tranca Rua, Exu Caveira, Maria Padilha, Pombagira Cigana, Zé Pilintra, Preto Velho, Baiana, Boiadeiro e muitas outras imagens de axé, além de quadros e mandalas de orixás para a parede do congá.",
      "As imagens saem cruas, em gesso branco, para você pintar com as cores de cada entidade. Várias também estão disponíveis já pintadas à mão. Lojas de artigos religiosos e artesãos compram no atacado a partir de R$ 300.",
    ],
  },
  esoterico: {
    title: "Esculturas Esotéricas e de Mitologia em Gesso",
    description: "Deusas, bruxas, dragões, caveiras, esfinges e incensários em gesso para pintar. Peças esotéricas direto da fábrica em São Paulo, varejo e atacado.",
    intro: "Esculturas esotéricas e de mitologia em gesso: deusas, bruxas, dragões, esfinges, caveiras, incensários e bustos clássicos.",
    about: [
      "Peças como Hécate, Deusa Tríplice, Freya, Lilith, Gaia, Afrodite, Baphomet, dragões e caveiras decoradas fazem sucesso em lojas esotéricas, altares e decoração mística.",
      "Todas vão cruas, prontas para pintura, pátina ou dourado. Atacado a partir de R$ 300, misturando modelos e tamanhos.",
    ],
  },
  "budas-oriental": {
    title: "Budas e Peças Orientais em Gesso para Pintar",
    description: "Budas, Ganesha, Daruma, samurai e peças orientais em gesso, direto da fábrica em São Paulo. Para pintar ou já pintadas, varejo e atacado.",
    intro: "Budas, Ganesha, Rama e Sita, Daruma, samurais e outras peças de inspiração oriental em gesso.",
    about: [
      "O Buda em gesso é uma das peças de decoração mais procuradas para salas, cantos de meditação, espaços de yoga e consultórios. Temos Buda sentado, Buda da fortuna, budinhas e Ganesha em vários tamanhos.",
      "Pintadas em dourado, cobre ou tons de pedra, ficam com cara de peça importada. Atacado a partir de R$ 300.",
    ],
  },
  etnias: {
    title: "Africanas, Namoradeiras e Peças Étnicas em Gesso",
    description: "Africanas, madames, namoradeiras, máscaras africanas e carrancas em gesso para pintar. Direto da fábrica em São Paulo, varejo e atacado.",
    intro: "Esculturas de africanas, madames, namoradeiras, máscaras africanas, carrancas e peças de arte popular em gesso.",
    about: [
      "Peças com traços culturais marcantes, muito usadas na decoração com estilo afro, rústico e de arte popular brasileira, como as namoradeiras de janela e as carrancas.",
      "Saem cruas para você pintar do seu jeito. Atacado a partir de R$ 300, misturando modelos.",
    ],
  },
  animais: {
    title: "Animais de Gesso para Pintar: Corujas, Elefantes e Mais",
    description: "Animais em gesso para pintar: corujas, elefantes, panteras, leões, cavalos, sapos e muito mais. Direto da fábrica em São Paulo, varejo e atacado.",
    intro: "Esculturas de animais em gesso: corujas, elefantes, panteras, leões, cavalos, porquinhos, sapos, águias e muito mais.",
    about: [
      "Os animais de gesso estão entre as peças que mais vendem pintadas. A coruja e o elefante da sorte são clássicos da decoração, e as panteras e leões dão um ar sofisticado a salas e escritórios.",
      "Todas vão cruas, prontas para pintar. Atacado a partir de R$ 300.",
    ],
  },
  "cachorros-gatos": {
    title: "Cachorros e Gatos de Gesso para Pintar",
    description: "Cachorros e gatos em gesso de várias raças para pintar: pug, buldogue, pinscher, shih tzu, labrador e mais. Direto da fábrica, varejo e atacado.",
    intro: "Cachorros e gatos em gesso, de várias raças, para pintar nas cores do seu bichinho.",
    about: [
      "Pug, buldogue francês, pinscher, yorkshire, shih tzu, labrador, beagle, vira-lata e gatos: pintados nas cores do pet, viram presente personalizado e lembrança para tutores.",
      "As peças saem cruas, em gesso branco. Atacado a partir de R$ 300, misturando raças e tamanhos.",
    ],
  },
  personagens: {
    title: "Personagens de Gesso para Pintar e Decorar Festas",
    description: "Personagens em gesso para pintar: heróis, desenhos e turminhas para decoração de festa, quarto infantil e lembrancinha. Varejo e atacado.",
    intro: "Personagens em gesso para pintar: heróis, desenhos animados e turminhas queridas pelas crianças.",
    about: [
      "As peças de personagens em gesso são muito usadas em decoração de festa infantil, centro de mesa, quarto de criança e lembrancinhas, e são ótimas para oficinas de pintura com crianças.",
      "Vão cruas, prontas para pintar. Atacado a partir de R$ 300.",
    ],
  },
  futebol: {
    title: "Peças de Futebol em Gesso: Quadros de Times e Taças",
    description: "Quadros de times, taças, bolas e camisas em gesso para pintar com as cores do time. Direto da fábrica em São Paulo, varejo e atacado.",
    intro: "Quadros de times, taças, bolas e camisas em gesso para pintar com as cores do seu time.",
    about: ["Presente certeiro para torcedores, decoração de bar, área do churrasco e festas temáticas. Peças cruas para pintar, atacado a partir de R$ 300."],
  },
  "natal-datas": {
    title: "Presépios, Papai Noel e Peças de Datas em Gesso",
    description: "Presépios, Papai Noel e decoração de Halloween em gesso para pintar. Peças de datas comemorativas direto da fábrica, varejo e atacado.",
    intro: "Presépios, Papai Noel e peças de datas comemorativas em gesso para pintar.",
    about: ["Peças que voltam todo ano para a decoração da casa e das vitrines. Vão cruas, prontas para pintar. Atacado a partir de R$ 300."],
  },
  decoracao: {
    title: "Esculturas Decorativas em Gesso para Pintar",
    description: "Esculturas decorativas em gesso: bustos clássicos, torsos, casais, sereias, carrinhos e mais. Para pintar ou pátina, direto da fábrica, varejo e atacado.",
    intro: "Esculturas decorativas em gesso: bustos clássicos, torsos, casais, sereias, carrinhos, bandejas e peças de estilo.",
    about: [
      "Peças de decoração em gesso que combinam com salas, quartos, escritórios e vitrines, bonitas pintadas, envelhecidas ou em tons neutros.",
      "Vão cruas, prontas para o acabamento que você quiser. Atacado a partir de R$ 300.",
    ],
  },
  "vasos-e-colunas": {
    title: "Vasos, Colunas e Peanhas de Gesso para Pintar",
    description: "Vasos, colunas, peanhas, pedestais, castiçais e centros de mesa em gesso para pintar. Direto da fábrica em São Paulo, varejo e atacado.",
    intro: "Vasos, colunas gregas, peanhas, pedestais, castiçais e centros de mesa em gesso.",
    about: [
      "As colunas e pedestais de gesso são muito usadas em decoração de festas, vitrines e para apoiar imagens. As peanhas deixam santos e orixás em destaque na parede.",
      "Os vasos de gesso são decorativos: use flores secas, artificiais ou um recipiente por dentro, porque o gesso não deve receber água direto. Atacado a partir de R$ 300.",
    ],
  },
};

export const sectionHref = (slug: string) => `/categoria/${slug}/`;
