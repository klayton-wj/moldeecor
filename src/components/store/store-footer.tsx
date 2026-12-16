import Link from "next/link";
import { BrandMark, Wordmark } from "@/components/layout/brand-mark";
import { Wave } from "@/components/home/wave";
import { MobileTabBar } from "./mobile-tabbar";
import { whatsappLink } from "@/lib/utils";

export function StoreFooter() {
  return (
    <footer className="mt-20 text-white/85">
      <MobileTabBar />
      <Wave className="text-tinta" />
      <div className="bg-tinta">
      <div className="mx-auto grid max-w-7xl grid-cols-2 gap-x-6 gap-y-10 px-5 py-12 lg:grid-cols-4 lg:py-14">
        <div className="col-span-2 lg:col-span-1">
          <p className="flex items-center gap-3 font-display text-3xl text-white">
            <BrandMark size={48} onDark />
            <Wordmark className="text-white" ampClass="text-[#F2A51C]" />
          </p>
          <p className="mt-3 text-[0.95rem]">Fábrica de artesanato em gesso em São Paulo, SP. Peças cruas e pintadas, varejo e atacado. Retirada na fábrica combinando pelo WhatsApp.</p>
        </div>
        <div>
          <h2 className="text-xl text-sol">Compre</h2>
          <ul className="mt-2 flex flex-col text-[0.95rem]">
            <li><Link href="/produtos/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Todos os produtos</Link></li>
            <li><Link href="/categoria/umbanda-candomble/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Umbanda e Candomblé</Link></li>
            <li><Link href="/categoria/catolicos/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Santos e Arte Sacra</Link></li>
            <li><Link href="/categoria/animais/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Animais</Link></li>
            <li><Link href="/revenda/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Revenda e atacado</Link></li>
          </ul>
        </div>
        <div>
          <h2 className="text-xl text-sol">Atendimento</h2>
          <ul className="mt-2 flex flex-col text-[0.95rem]">
            <li><a href={whatsappLink("Oi! Vim pelo site da Molde & Cor.")} target="_blank" rel="noreferrer" className="inline-flex min-h-11 items-center hover:text-white hover:underline">WhatsApp (11) 95974-2491</a></li>
            <li><a href="https://instagram.com/central_do_gesso062" target="_blank" rel="noreferrer" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Instagram @central_do_gesso062</a></li>
            <li><Link href="/minha-conta/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Minha conta e pedidos</Link></li>
          </ul>
        </div>
        <div>
          <h2 className="text-xl text-sol">Institucional</h2>
          <ul className="mt-2 flex flex-col text-[0.95rem]">
            <li><Link href="/guia/como-pintar-pecas-de-gesso/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Como pintar gesso</Link></li>
            <li><Link href="/trocas/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Trocas e devoluções</Link></li>
            <li><Link href="/termos/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Termos de uso</Link></li>
            <li><Link href="/privacidade/" className="inline-flex min-h-11 items-center hover:text-white hover:underline">Política de privacidade</Link></li>
          </ul>
        </div>
      </div>
      <p className="border-t border-white/10 px-5 pb-[calc(5.5rem+env(safe-area-inset-bottom))] pt-5 text-center text-sm text-white/70 lg:pb-5">© {new Date().getFullYear()} Molde & Cor · São Paulo, SP</p>
      </div>
    </footer>
  );
}

export function WhatsAppFloat() {
  return (
    <a href={whatsappLink("Oi! Vim pelo site da Molde & Cor e queria tirar uma dúvida.")} target="_blank" rel="noreferrer"
      aria-label="Falar no WhatsApp"
      className="fixed bottom-5 right-5 z-40 hidden size-14 place-items-center lg:grid rounded-full bg-[#25d366] text-white shadow-lg hover:scale-105">
      <svg viewBox="0 0 24 24" className="size-8 fill-current" aria-hidden><path d="M12.04 2C6.58 2 2.13 6.45 2.13 11.91c0 1.75.46 3.45 1.32 4.95L2.05 22l5.25-1.38c1.45.79 3.08 1.21 4.74 1.21 5.46 0 9.91-4.45 9.91-9.91C21.95 6.45 17.5 2 12.04 2zm5.8 14.03c-.24.68-1.42 1.3-1.95 1.34-.5.05-.97.23-3.27-.68-2.77-1.09-4.52-3.93-4.66-4.11-.13-.18-1.11-1.48-1.11-2.82s.7-2 .95-2.27c.25-.27.54-.34.72-.34l.52.01c.17.01.39-.06.61.47.24.55.79 1.9.86 2.04.07.14.11.3.02.48-.09.18-.14.3-.27.46-.14.16-.29.36-.41.48-.14.14-.28.29-.12.56.16.27.71 1.17 1.52 1.9 1.05.93 1.93 1.22 2.2 1.36.27.14.43.11.59-.07.16-.18.68-.79.86-1.07.18-.27.36-.23.61-.14.25.09 1.59.75 1.86.89.27.14.45.2.52.32.07.11.07.66-.17 1.33z"/></svg>
    </a>
  );
}
