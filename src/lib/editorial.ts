import { Church, Cat, Globe2, Smile, Landmark, Shapes, Sparkles, type LucideIcon } from "lucide-react";

/** Cor e ícone de cada categoria (a Molde & Cor ainda não tem fotos próprias no site). */
export const CATEGORY_LOOK: Record<string, { icon: LucideIcon; tint: string; ink: string }> = {
  religioes: { icon: Church, tint: "bg-lilas-100", ink: "text-lilas" },
  animais: { icon: Cat, tint: "bg-sol-100", ink: "text-[#9a6200]" },
  etnias: { icon: Globe2, tint: "bg-algodao-100", ink: "text-rosa" },
  animados: { icon: Smile, tint: "bg-elefante-100", ink: "text-elefante-600" },
  "vasos-e-colunas": { icon: Landmark, tint: "bg-nuvem", ink: "text-tinta" },
  diversificado: { icon: Shapes, tint: "bg-menta-100", ink: "text-elefante-600" },
};
const FALLBACK = Object.values(CATEGORY_LOOK);
export const lookFor = (slug: string, i = 0) => CATEGORY_LOOK[slug] ?? FALLBACK[i % FALLBACK.length] ?? { icon: Sparkles, tint: "bg-nuvem", ink: "text-tinta" };
