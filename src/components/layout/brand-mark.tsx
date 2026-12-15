import { useId } from "react";

const SHAPE = "M32 4C42 4 46 12 43 20C52 24 56 34 54 46C52 56 44 60 32 60C20 60 12 56 10 46C8 34 12 24 21 20C18 12 22 4 32 4Z";

/** Símbolo da Molde & Cor: peça de gesso metade branca (crua) e metade pintada. */
export function BrandMark({ size = 40, onDark = false, className }: { size?: number; onDark?: boolean; className?: string }) {
  const id = useId().replace(/:/g, "");
  return (
    <svg width={size} height={size} viewBox="0 0 64 64" aria-hidden className={className}>
      <defs>
        <clipPath id={`s${id}`}><path d={SHAPE} /></clipPath>
        <clipPath id={`h${id}`}><rect x="32" width="32" height="64" /></clipPath>
      </defs>
      <path d={SHAPE} fill={onDark ? "#FAF8F4" : "#FFFFFF"} />
      <g clipPath={`url(#s${id})`}>
        <g clipPath={`url(#h${id})`}>
          <rect width="64" height="26" fill="#E4472F" />
          <rect y="26" width="64" height="18" fill="#F2A51C" />
          <rect y="44" width="64" height="20" fill="#1F9C8F" />
        </g>
      </g>
      {!onDark && <path d={SHAPE} fill="none" stroke="#1C2540" strokeWidth="3.2" />}
    </svg>
  );
}

/** Nome escrito: "molde&cor" com o & em tomate. */
export function Wordmark({ className, ampClass = "text-[#E4472F]" }: { className?: string; ampClass?: string }) {
  return (
    <span className={className} style={{ fontFamily: "var(--font-display)", fontWeight: 800, letterSpacing: "-0.04em" }}>
      molde<span className={ampClass}>&amp;</span>cor
    </span>
  );
}
