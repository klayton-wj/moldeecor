import type { Metadata, Viewport } from "next";
import "./globals.css";
import { AuthProvider } from "@/components/auth/auth-provider";
import { ConfigWarning } from "@/components/layout/config-warning";
import { Consent } from "@/components/layout/consent";
import { SITE_URL } from "@/lib/catalog-build";

const description = "Artesanato em gesso direto da fábrica em São Paulo: mais de 800 peças de gesso para pintar, imagens de santos e umbanda, budas, animais, esculturas, vasos e colunas. Crua ou pintada, varejo e atacado a partir de R$ 300.";

export const metadata: Metadata = {
  metadataBase: new URL(SITE_URL + "/"),
  title: { default: "Molde & Cor | Artesanato em Gesso Direto da Fábrica", template: "%s | Molde & Cor" },
  description,
  keywords: ["artesanato em gesso", "peças de gesso para pintar", "peças de gesso cru", "imagens de gesso", "esculturas de gesso", "imagens de umbanda em gesso", "santos de gesso", "gesso atacado", "fábrica de artesanato em gesso"],
  alternates: { canonical: "./" },
  openGraph: { type: "website", locale: "pt_BR", siteName: "Molde & Cor", title: "Molde & Cor | Artesanato em Gesso Direto da Fábrica", description, images: [{ url: "share.jpg", width: 1200, height: 630 }] },
  twitter: { card: "summary_large_image" },
  robots: { index: true, follow: true },
};

export const viewport: Viewport = { themeColor: "#ffffff" };

const organization = {
  "@context": "https://schema.org",
  "@type": "Store",
  name: "Molde & Cor",
  url: SITE_URL,
  logo: `${SITE_URL}/icon-512.png`,
  description,
  address: { "@type": "PostalAddress", streetAddress: "Rua Douradoquara, 92", addressLocality: "São Paulo", addressRegion: "SP", postalCode: "03939-010", addressCountry: "BR" },
  areaServed: "BR",
  priceRange: "R$",
  telephone: "+55-11-95974-2491",
  sameAs: ["https://instagram.com/central_do_gesso062"],
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="pt-BR">
      <body>
        <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(organization) }} />
        <AuthProvider>
          <ConfigWarning />
          {children}
          <Consent />
        </AuthProvider>
      </body>
    </html>
  );
}
