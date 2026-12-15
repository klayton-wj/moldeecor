import { Bird, Church, Dog, Flame, Flower2, Frame, Globe2, Landmark, Moon, Smile, Sparkles, TreePine, Trophy, type LucideIcon } from "lucide-react";

/** Cor e ícone de cada seção da loja (ver scripts/secoes.py). */
export const CATEGORY_LOOK: Record<string, { icon: LucideIcon; tint: string; ink: string }> = {
  catolicos: { icon: Church, tint: "bg-elefante-100", ink: "text-elefante-600" },
  "umbanda-candomble": { icon: Flame, tint: "bg-algodao-100", ink: "text-rosa" },
  esoterico: { icon: Moon, tint: "bg-lilas-100", ink: "text-lilas" },
  "budas-oriental": { icon: Flower2, tint: "bg-sol-100", ink: "text-[#9a6200]" },
  etnias: { icon: Globe2, tint: "bg-algodao-100", ink: "text-rosa-escuro" },
  animais: { icon: Bird, tint: "bg-menta-100", ink: "text-elefante-600" },
  "cachorros-gatos": { icon: Dog, tint: "bg-sol-100", ink: "text-[#9a6200]" },
  personagens: { icon: Smile, tint: "bg-elefante-100", ink: "text-elefante-600" },
  futebol: { icon: Trophy, tint: "bg-menta-100", ink: "text-ok" },
  "natal-datas": { icon: TreePine, tint: "bg-algodao-100", ink: "text-rosa" },
  decoracao: { icon: Frame, tint: "bg-nuvem", ink: "text-tinta" },
  "vasos-e-colunas": { icon: Landmark, tint: "bg-linho", ink: "text-tinta" },
};
const FALLBACK = Object.values(CATEGORY_LOOK);
export const lookFor = (slug: string, i = 0) => CATEGORY_LOOK[slug] ?? FALLBACK[i % FALLBACK.length] ?? { icon: Sparkles, tint: "bg-nuvem", ink: "text-tinta" };
