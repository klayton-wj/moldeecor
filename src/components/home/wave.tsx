import { cn } from "@/lib/utils";

/** Faixa de pintura entre seções: as três cores da metade pintada do símbolo.
 *  `className` e `flip` ficam por compatibilidade com o layout antigo. */
export function Wave({ className, flip }: { className?: string; flip?: boolean }) {
  return (
    <div aria-hidden className={cn("flex h-2 w-full", flip && "flex-row-reverse", className)}>
      <span className="flex-[3] bg-[#E4472F]" /><span className="flex-[2] bg-sol" /><span className="flex-[2] bg-menta" />
    </div>
  );
}

/** Título de seção com a pincelada de três cores embaixo. */
export function SectionTitle({ children, kicker, className }: { children: React.ReactNode; kicker?: string; className?: string }) {
  return (
    <div className={className}>
      {kicker && <p className="mb-1 text-lg font-bold text-rosa">{kicker}</p>}
      <h2 className="text-4xl sm:text-5xl">{children}</h2>
      <span aria-hidden className="mt-3 flex h-1.5 w-24 overflow-hidden rounded-full"><span className="flex-[3] bg-[#E4472F]" /><span className="flex-[2] bg-sol" /><span className="flex-[2] bg-menta" /></span>
    </div>
  );
}
