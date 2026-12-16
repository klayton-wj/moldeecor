import type { Metadata } from "next";
import { StoreHeader } from "@/components/store/store-header";
import { StoreFooter } from "@/components/store/store-footer";
import { whatsappLink } from "@/lib/utils";

export const metadata: Metadata = { title: "Trocas e devoluções", description: "Como trocar ou devolver uma peça da Molde & Cor: arrependimento, peça quebrada no transporte, defeito e passo a passo.", alternates: { canonical: "./" } };

const BLOCKS: { t: string; p: string[] }[] = [
  { t: "Arrependimento: 7 dias", p: ["Comprou pelo site e mudou de ideia? Você tem 7 dias corridos a partir do recebimento para desistir, como garante o Código de Defesa do Consumidor (art. 49).",
    "A peça precisa voltar inteira, sem pintura e na embalagem em que chegou. Devolvemos o valor pago, incluindo o frete de ida, pelo mesmo meio de pagamento."] },
  { t: "Peça quebrada no transporte", p: ["Gesso é frágil e embalamos cada peça com cuidado. Se mesmo assim ela chegar quebrada, fotografe a caixa e a peça antes de jogar a embalagem fora e fale com a gente em até 7 dias do recebimento.",
    "Com as fotos, enviamos outra peça igual sem custo ou devolvemos o valor, como você preferir."] },
  { t: "Defeito de fabricação: 90 dias", p: ["Rachadura, falha no molde ou bolha que comprometa a peça? Você tem 90 dias a partir do recebimento para reclamar. Trocamos a peça ou devolvemos o valor."] },
  { t: "Peças pintadas sob encomenda", p: ["A pintura à mão é feita para o seu pedido, por isso cada peça é única e pode ter pequenas diferenças de tom em relação a outra igual.",
    "Se a pintura chegar com defeito ou diferente do que foi combinado, refazemos sem custo. Para desistência de peça pintada sem defeito, fale com a gente antes: avaliamos caso a caso."] },
  { t: "Peça pintada por você", p: ["Depois de pintada pelo cliente, a peça não pode ser devolvida por arrependimento, porque não pode mais ser vendida. A garantia de defeito de fabricação continua valendo."] },
  { t: "Revenda (atacado)", p: ["Pedidos de atacado têm a mesma garantia para peças quebradas no transporte e defeitos de fabricação. Trocas por giro de estoque seguem o combinado com cada revendedor."] },
  { t: "Como pedir", p: ["Mande no WhatsApp o número do pedido, fotos da peça e da embalagem e o motivo. Respondemos em até 1 dia útil com a etiqueta de envio ou o endereço da fábrica para entrega em mãos (Jardim São Gabriel, São Paulo)."] },
];

export default function TrocasPage() {
  return (
    <>
      <StoreHeader />
      <main className="mx-auto max-w-3xl px-5 py-10">
        <h1 className="text-4xl sm:text-5xl">Trocas e devoluções</h1>
        <p className="mt-3 text-lg text-tinta-soft">Se alguma peça não chegou como você esperava, a gente resolve junto.</p>
        <div className="mt-8 flex flex-col gap-4">
          {BLOCKS.map((b) => (
            <section key={b.t} className="rounded-3xl bg-white p-5 sm:p-6">
              <h2 className="text-2xl">{b.t}</h2>
              {b.p.map((x) => <p key={x} className="mt-2">{x}</p>)}
            </section>
          ))}
        </div>
        <a href={whatsappLink("Oi! Quero trocar ou devolver um produto. Número do pedido: ")} target="_blank" rel="noreferrer"
          className="mt-8 inline-flex min-h-12 items-center rounded-full bg-[#1f9d55] px-6 font-extrabold text-white">Pedir troca pelo WhatsApp</a>
      </main>
      <StoreFooter />
    </>
  );
}
