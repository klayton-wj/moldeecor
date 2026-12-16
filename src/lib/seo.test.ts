import { describe, expect, test } from "vitest";
import { productAlt, productTitle, SECTION_SEO } from "./seo";
import SECOES from "./secoes.json";

describe("SEO das peças e seções", () => {
  test("título com material, medida e intenção de compra, sem passar de 58 caracteres", () => {
    expect(productTitle({ name: "Pantera P", dimensions: "25 x 17 cm" })).toBe("Pantera P em Gesso 25 x 17 cm para Pintar");
    const long = productTitle({ name: "Nossa Senhora Desatadora dos Nós com Anjos", dimensions: "45 x 20 cm" });
    expect(long.length).toBeLessThanOrEqual(58);
    expect(long).toContain("em Gesso");
  });

  test("texto da foto diz o que é a peça", () => {
    expect(productAlt({ name: "Cigana", dimensions: "43 x 18 cm" })).toBe("Cigana, peça de gesso cru de 43 x 18 cm");
  });

  test("toda seção da loja tem título, descrição e texto próprios", () => {
    for (const [slug] of SECOES as [string, string, number][]) {
      const s = SECTION_SEO[slug];
      expect(s, slug).toBeTruthy();
      expect(s.description.length).toBeLessThanOrEqual(160);
      expect(s.title.length).toBeLessThanOrEqual(60);
    }
  });
});
