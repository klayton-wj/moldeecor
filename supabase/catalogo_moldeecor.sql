-- =============================================================================
-- Molde & Cor (antiga Central do Gesso) — catálogo completo
-- GERADO por scripts/montar-catalogo.py a partir do site antigo (centraldogessoartesanatos.com.br).
-- Não edite à mão: rode o script de novo. Preços = preços do site antigo + 30%.
--   Varejo  = preço "Varejo" antigo x 1,30  (sem varejo no site antigo: atacado x 1,25 x 1,30)
--   Atacado = preço "Atacado" antigo x 1,30 (tabela wholesale_prices, só revendedor aprovado vê)
-- Fotos em public/produtos/<slug>.webp (servidas pelo próprio site).
-- Caixa e peso para o frete (Correios) são ESTIMADOS por scripts/embalagem.py: pese e meça as mais vendidas
-- e corrija no painel. Peças acima do limite dos Correios (100 cm, 200 cm somados, 30 kg) não terão cotação.
-- Algumas peças têm também a opção "Pintada à mão" (SKU com -PINT, 7 dias úteis de produção).
-- Rode DEPOIS das migrations e do seed.sql.
-- =============================================================================

update public.products set active = false, featured = false
where slug in ('lencol-com-elastico', 'fraldas-personalizadas', 'toalha-capuz-bordada', 'kit-berco-safari');

update public.settings set
  store_name = 'Molde & Cor',
  instagram_handle = 'central_do_gesso062',
  whatsapp_number = '5511959742491',
  wholesale_min_first_order_cents = 30000,
  wholesale_min_reorder_cents = 30000;

-- Seções da loja (scripts/secoes.py). As antigas saem da vitrine.
update public.categories set active = false where slug not in ('catolicos', 'umbanda-candomble', 'esoterico', 'budas-oriental', 'etnias', 'animais', 'cachorros-gatos', 'personagens', 'futebol', 'natal-datas', 'decoracao', 'vasos-e-colunas');

insert into public.categories (name, slug, sort_order) values
  ('Santos e Arte Sacra', 'catolicos', 1),
  ('Umbanda e Candomblé', 'umbanda-candomble', 2),
  ('Esotérico e Mitologia', 'esoterico', 3),
  ('Budas e Oriental', 'budas-oriental', 4),
  ('Africanas e Etnias', 'etnias', 5),
  ('Animais', 'animais', 6),
  ('Cachorros e Gatos', 'cachorros-gatos', 7),
  ('Personagens', 'personagens', 8),
  ('Futebol', 'futebol', 9),
  ('Natal e Datas', 'natal-datas', 10),
  ('Decoração e Esculturas', 'decoracao', 11),
  ('Vasos, Colunas e Pedestais', 'vasos-e-colunas', 12)
on conflict (slug) do update set name = excluded.name, sort_order = excluded.sort_order, active = true;

drop table if exists _cat;
create temp table _cat (cat text, name text, slug text, dims text, ref text, sku text, retail int, wholesale int, launch boolean, painted int, painted_wholesale int, description text, seo_description text,
  box_length int, box_width int, box_height int, weight_g int);
insert into _cat values
('esoterico','Deusa Hecate','deusa-hecate-22x10','22 x 10 cm','918','MC-918',1300,1040,false,0,0,'Deusa Hecate em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça média, com 22 x 10 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deusa Hecate em gesso (22 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,16,13,500),
('animais','Pantera P','pantera-p-25x17','25 x 17 cm','921','MC-921',1560,1300,false,6490,4540,'Pantera P em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 25 x 17 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pantera P em gesso (25 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,23,18,1250),
('catolicos','Nossa Senhora de Nazaré','nossa-senhora-de-nazare-28x17','28 x 17 cm','924','MC-924',1560,1300,false,7990,5590,'Nossa Senhora de Nazaré em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 28 x 17 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Nossa Senhora de Nazaré em gesso (28 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,23,18,1400),
('catolicos','Nha Chica M','nha-chica-m-22x12','22 x 12 cm','917','MC-917',1560,1300,false,6490,4540,'Imagem de Nha Chica M em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 22 x 12 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Nha Chica M em gesso (22 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,18,14,650),
('umbanda-candomble','Malandra','malandra-28x09','28 x 09 cm','920','MC-920',1560,1300,false,0,0,'Imagem de Malandra em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 28 x 09 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Malandra em gesso (28 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,15,12,500),
('umbanda-candomble','Exu Caveira no Trono','exu-caveira-no-trono-28x10','28 x 10 cm','919','MC-919',1560,1300,false,7990,5590,'Imagem de Exu Caveira no Trono em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 28 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Caveira no Trono em gesso (28 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,16,13,600),
('umbanda-candomble','Cigana','cigana-43x18','43 x 18 cm','925','MC-925',1950,1560,false,14990,10490,'Imagem de Cigana em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 43 x 18 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigana em gesso (43 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,24,19,2300),
('animais','Pantera Correndo P','pantera-correndo-p-10x36','10 x 36 cm','926','MC-926',2600,1950,false,0,0,'Pantera Correndo P em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 10 x 36 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pantera Correndo P em gesso (10 x 36 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,16,13,700),
('vasos-e-colunas','Vasinho/Porta Velas Flor de Lotus','vasinho-porta-velas-flor-de-lotus-04x08','04 x 08 cm','927','MC-927',390,260,false,0,0,'Vasinho/Porta Velas Flor de Lotus é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça pequena, com 04 x 08 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho/Porta Velas Flor de Lotus em gesso (04 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,10,200),
('umbanda-candomble','Tata Caveira GG','tata-caveira-gg-100x60','100 x 60 cm','929','MC-929',91000,91000,false,0,0,'Imagem de Tata Caveira GG em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 100 x 60 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tata Caveira GG em gesso (100 x 60 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',106,66,48,30000),
('esoterico','Incensário Canelado','incensario-canelado-03x08','03 x 08 cm','928','MC-928',390,260,false,0,0,'Incensário Canelado é um incensário em gesso que deixa o canto de meditação ou o altar mais bonito. Peça pequena, com 03 x 08 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Incensário Canelado em gesso (03 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,9,200),
('vasos-e-colunas','Vaso Arabesco','vaso-arabesco-40x21','40 x 21 cm','923','MC-923',2210,1950,false,0,0,'Vaso Arabesco é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 40 x 21 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Arabesco em gesso (40 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,27,21,2850),
('esoterico','Quadro Afrodite','quadro-afrodite-90x33','90 x 33 cm','916','MC-916',3900,3250,false,0,0,'Quadro Afrodite é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 90 x 33 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Afrodite em gesso (90 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',96,39,9,3700),
('natal-datas','Presepio de Encaixe G','presepio-de-encaixe-g-36x20','36 x 20 cm','922','MC-922',4550,3900,false,0,0,'Presepio de Encaixe G é um presépio em gesso, tradicional e cheio de significado para o Natal. Peça grande, com 36 x 20 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Presepio de Encaixe G em gesso (36 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,26,20,2350),
('umbanda-candomble','Cosme, Damião e Doum','cosme-damiao-e-doum-60x20','60 x 20 cm','912','MC-912',14950,13000,false,0,0,'Imagem de Cosme, Damião e Doum em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 60 x 20 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cosme, Damião e Doum em gesso (60 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,26,20,3850),
('umbanda-candomble','Chica Baiana','chica-baiana-32x14','32 x 14 cm','915','MC-915',2080,1820,false,0,0,'Chica Baiana em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 32 x 14 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Chica Baiana em gesso (32 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,20,16,1100),
('umbanda-candomble','Pombagira Cacurucaia','pombagira-cacurucaia-23x09','23 x 09 cm','914','MC-914',1300,1040,false,0,0,'Pombagira Cacurucaia em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 23 x 09 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pombagira Cacurucaia em gesso (23 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,15,12,450),
('umbanda-candomble','Nanã M','nana-m-43x14','43 x 14 cm','910','MC-910',1950,1560,false,0,0,'Nanã M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 43 x 14 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Nanã M em gesso (43 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,20,16,1450),
('umbanda-candomble','Iemanja M','iemanja-m-40x17','40 x 17 cm','902','MC-902',1950,1560,false,14990,10490,'Imagem de Iemanja M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 40 x 17 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanja M em gesso (40 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,23,18,1950),
('umbanda-candomble','Ogum M','ogum-m-40x19','40 x 19 cm','901','MC-901',1950,1560,false,14990,10490,'Imagem de Ogum M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 40 x 19 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ogum M em gesso (40 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,25,19,2350),
('umbanda-candomble','Xango M','xango-m-43x15','43 x 15 cm','909','MC-909',2440,1950,false,14990,10490,'Xango M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 43 x 15 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Xango M em gesso (43 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,21,16,1650),
('vasos-e-colunas','Centro de Mesa Canelado','centro-de-mesa-canelado-18x30','18 x 30 cm','904','MC-904',2600,2340,false,0,0,'Centro de Mesa Canelado: peça de gesso para centro de mesa, aparador ou buffet. Peça média, com 18 x 30 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Centro de Mesa Canelado em gesso (18 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,24,19,1650),
('vasos-e-colunas','Centro de Mesa Arabesco','centro-de-mesa-arabesco-19x30','19 x 30 cm','903','MC-903',2600,2340,false,0,0,'Centro de Mesa Arabesco: peça de gesso para centro de mesa, aparador ou buffet. Peça média, com 19 x 30 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Centro de Mesa Arabesco em gesso (19 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,25,19,1800),
('personagens','Baby Yoda','baby-yoda-28x17','28 x 17 cm','911','MC-911',1300,910,false,0,0,'Baby Yoda em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 28 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Baby Yoda em gesso (28 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,23,18,1400),
('umbanda-candomble','Mae Rainha','mae-rainha-22x09','22 x 09 cm','906','MC-906',1300,1040,false,0,0,'Mae Rainha em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 22 x 09 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mae Rainha em gesso (22 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,15,12,400),
('catolicos','Nossa Senhora de Guadalupe','nossa-senhora-de-guadalupe-32x13','32 x 13 cm','900','MC-900',1560,1300,false,7990,5590,'Imagem de Nossa Senhora de Guadalupe em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 32 x 13 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Nossa Senhora de Guadalupe em gesso (32 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,19,15,1000),
('natal-datas','Papai Noel Sentado','papai-noel-sentado-18x10','18 x 10 cm','905','MC-905',1300,1040,false,0,0,'Papai Noel Sentado em gesso, peça para deixar a casa no clima da data. Peça média, com 18 x 10 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Papai Noel Sentado em gesso (18 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,16,13,400),
('etnias','Vozinho e Vozinha','vozinho-e-vozinha-13x13','13 x 13 cm','907','MC-907',1300,1040,false,0,0,'Vozinho e Vozinha em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça pequena, com 13 x 13 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vozinho e Vozinha em gesso (13 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,19,15,500),
('etnias','Africana com Jarro M','africana-com-jarro-m-28x10','28 x 10 cm','908','MC-908',1560,1300,false,0,0,'Africana com Jarro M em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça média, com 28 x 10 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana com Jarro M em gesso (28 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,16,13,600),
('animais','Urso Mesa de Centro','urso-mesa-de-centro-39x68','39 x 68 cm','913','MC-913',19500,16900,false,0,0,'Urso Mesa de Centro em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 39 x 68 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Urso Mesa de Centro em gesso (39 x 68 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',74,45,33,16050),
('esoterico','Baphomet P','baphomet-p-25x16','25 x 16 cm','879','MC-879',1950,1560,false,0,0,'Baphomet P em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça média, com 25 x 16 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Baphomet P em gesso (25 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,22,17,1150),
('futebol','Quadro Corinthians G','quadro-corinthians-g-54x25','54 x 25 cm','248','MC-248',1300,910,false,0,0,'Quadro Corinthians G: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 54 x 25 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Corinthians G em gesso (54 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',60,31,9,1750),
('futebol','Quadro Corinthians P','quadro-corinthians-p-32x27','32 x 27 cm','525','MC-525',1300,910,false,0,0,'Quadro Corinthians P é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 32 x 27 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Corinthians P em gesso (32 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,33,9,1200),
('decoracao','Bandeja Bubble','bandeja-bubble-11x16','11 x 16 cm','895','MC-895',910,650,false,0,0,'Bandeja Bubble em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça média, com 11 x 16 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bandeja Bubble em gesso (11 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',22,17,14,450),
('esoterico','Ofertório Concha','ofertorio-concha-02x10','02 x 10 cm','896','MC-896',650,390,false,0,0,'Ofertório Concha em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça pequena, com 02 x 10 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ofertório Concha em gesso (02 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,8,200),
('budas-oriental','Incensário Lakshmi','incensario-lakshmi-08x08','08 x 08 cm','897','MC-897',650,390,false,0,0,'Incensário Lakshmi: incensário de gesso para apoiar o incenso com segurança e estilo. Peça pequena, com 08 x 08 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Incensário Lakshmi em gesso (08 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,14,12,250),
('budas-oriental','Incensário Buda P','incensario-buda-p-04x08','04 x 08 cm','898','MC-898',650,390,false,0,0,'Incensário Buda P é um incensário em gesso que deixa o canto de meditação ou o altar mais bonito. Peça pequena, com 04 x 08 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Incensário Buda P em gesso (04 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,10,200),
('catolicos','Santo Antônio','santo-antonio-26x08','26 x 08 cm','887','MC-887',1560,1300,false,6490,4540,'Imagem de Santo Antônio em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 26 x 08 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Santo Antônio em gesso (26 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,14,12,400),
('umbanda-candomble','Santa Sara M','santa-sara-m-33x10','33 x 10 cm','892','MC-892',1560,1300,false,0,0,'Santa Sara M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 33 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Santa Sara M em gesso (33 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,16,13,650),
('natal-datas','Presepio de Encaixe M','presepio-de-encaixe-m-18x22','18 x 22 cm','893','MC-893',3250,2600,false,0,0,'Presepio de Encaixe M: presépio em gesso para montar o Natal em família. Peça média, com 18 x 22 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Presepio de Encaixe M em gesso (18 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,24,19,1250),
('catolicos','N.S. da Medalha Milagrosa','n-s-da-medalha-milagrosa-36x19','36 x 19 cm','894','MC-894',1950,1560,false,0,0,'N.S. da Medalha Milagrosa em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 36 x 19 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N.S. da Medalha Milagrosa em gesso (36 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,25,19,2150),
('decoracao','Sereia','sereia-27x25','27 x 25 cm','899','MC-899',1950,1560,false,0,0,'Sereia em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça média, com 27 x 25 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sereia em gesso (27 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,31,24,2750),
('umbanda-candomble','Exu Tiriri','exu-tiriri-20x07','20 x 07 cm','878','MC-878',1300,1040,false,0,0,'Exu Tiriri em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 20 x 07 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Tiriri em gesso (20 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,13,12,350),
('umbanda-candomble','Exu Marabo P','exu-marabo-p-22x12','22 x 12 cm','889','MC-889',1300,1040,false,0,0,'Imagem de Exu Marabo P em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 22 x 12 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Marabo P em gesso (22 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,18,14,650),
('umbanda-candomble','Cigano M','cigano-m-45x14','45 x 14 cm','890','MC-890',1950,1560,false,0,0,'Cigano M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 45 x 14 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigano M em gesso (45 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,20,16,1500),
('umbanda-candomble','Oxossi P','oxossi-p-21x14','21 x 14 cm','888','MC-888',1300,1040,false,0,0,'Oxossi P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 21 x 14 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxossi P em gesso (21 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,20,16,800),
('umbanda-candomble','Mini Casal Preto Velho','mini-casal-preto-velho-09x07','09 x 07 cm','891','MC-891',650,390,false,0,0,'Imagem de Mini Casal Preto Velho em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça pequena, com 09 x 07 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Casal Preto Velho em gesso (09 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,13,12,250),
('umbanda-candomble','Maria Mulambo P','maria-mulambo-p-21x08','21 x 08 cm','885','MC-885',1300,1040,false,0,0,'Maria Mulambo P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 21 x 08 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Maria Mulambo P em gesso (21 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,14,12,350),
('umbanda-candomble','Maria Mulambo M','maria-mulambo-m-41x17','41 x 17 cm','886','MC-886',1950,1560,false,0,0,'Imagem de Maria Mulambo M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 41 x 17 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Maria Mulambo M em gesso (41 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',47,23,18,1950),
('vasos-e-colunas','Mini Vasinho Geométrico','mini-vasinho-geometrico-08x08','08 x 08 cm','882','MC-882',650,520,false,0,0,'Mini Vasinho Geométrico: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça pequena, com 08 x 08 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Vasinho Geométrico em gesso (08 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,14,12,250),
('vasos-e-colunas','Pedestal Anjos','pedestal-anjos-52x33','52 x 33 cm','883','MC-883',5200,4550,false,0,0,'Pedestal Anjos é um pedestal em gesso que eleva a peça e valoriza a decoração. Peça grande, com 52 x 33 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pedestal Anjos em gesso (52 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',58,39,29,8850),
('vasos-e-colunas','Mini Vasinho Bolinhas','mini-vasinho-bolinhas-07x08','07 x 08 cm','881','MC-881',650,520,false,0,0,'Mini Vasinho Bolinhas: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça pequena, com 07 x 08 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Vasinho Bolinhas em gesso (07 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,13,12,200),
('vasos-e-colunas','Mini Vasinho Listras','mini-vasinho-listras-07x08','07 x 08 cm','880','MC-880',650,520,false,0,0,'Mini Vasinho Listras: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça pequena, com 07 x 08 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Vasinho Listras em gesso (07 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,13,12,200),
('vasos-e-colunas','Vaso Romano','vaso-romano-48x33','48 x 33 cm','884','MC-884',4550,3900,false,0,0,'Vaso Romano: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 48 x 33 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Romano em gesso (48 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,39,29,8200),
('etnias','Africana com Saco D’agua','africana-com-saco-dagua-56x14','56 x 14 cm','107','MC-107',2340,1950,false,0,0,'Africana com Saco D’agua em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 56 x 14 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana com Saco D’agua em gesso (56 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',62,20,16,1850),
('decoracao','Torso Feminino','torso-feminino-22x09','22 x 09 cm','873','MC-873',1560,1300,false,0,0,'Torso Feminino em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 22 x 09 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Torso Feminino em gesso (22 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,15,12,400),
('umbanda-candomble','Pombagira G','pombagira-g-70x25','70 x 25 cm','860','MC-860',6500,5850,false,0,0,'Pombagira G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 70 x 25 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pombagira G em gesso (70 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',76,31,24,6900),
('esoterico','Pirâmide','piramide-14x18','14 x 18 cm','871','MC-871',1300,910,false,0,0,'Pirâmide em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça média, com 14 x 18 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pirâmide em gesso (14 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,20,16,700),
('vasos-e-colunas','Peanha Pequena','peanha-pequena-11x10','11 x 10 cm','858','MC-858',910,650,false,0,0,'Peanha Pequena é uma peanha em gesso, ideal para colocar imagens na parede, no oratório ou no congá. Peça pequena, com 11 x 10 cm (altura x largura). Deixa a imagem em destaque e protegida, no alto da parede.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Peanha Pequena em gesso (11 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,16,13,300),
('vasos-e-colunas','Peanha Grande','peanha-grande-24x21','24 x 21 cm','859','MC-859',1560,1300,false,0,0,'Peanha Grande é uma peanha em gesso, ideal para colocar imagens na parede, no oratório ou no congá. Peça média, com 24 x 21 cm (altura x largura). Deixa a imagem em destaque e protegida, no alto da parede.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Peanha Grande em gesso (24 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,27,21,1750),
('catolicos','N.S. Silêncio P','n-s-silencio-p-20x06','20 x 06 cm','866','MC-866',910,650,false,0,0,'Imagem de N.S. Silêncio P em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 20 x 06 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N.S. Silêncio P em gesso (20 x 06 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,12,12,300),
('catolicos','N. S. Silêncio M','n-s-silencio-m-28x07','28 x 07 cm','867','MC-867',1300,1040,false,0,0,'N. S. Silêncio M em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 28 x 07 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N. S. Silêncio M em gesso (28 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,13,12,400),
('decoracao','Menina Vasinho Silencio','menina-vasinho-silencio-10x07','10 x 07 cm','861','MC-861',780,520,false,0,0,'Menina Vasinho Silencio é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça pequena, com 10 x 07 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Menina Vasinho Silencio em gesso (10 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,13,12,250),
('decoracao','Mascara Veneziana G','mascara-veneziana-g-65x30','65 x 30 cm','875','MC-875',2210,1950,false,0,0,'Mascara Veneziana G: máscara decorativa de gesso para parede, com traços marcantes. Peça grande, com 65 x 30 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Veneziana G em gesso (65 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,36,9,2500),
('catolicos','Mãos Santa Ceia','maos-santa-ceia-16x11','16 x 11 cm','865','MC-865',1300,1040,false,0,0,'Mãos Santa Ceia em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 16 x 11 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mãos Santa Ceia em gesso (16 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',22,17,14,450),
('umbanda-candomble','Índio Caboclo M','indio-caboclo-m-48x17','48 x 17 cm','869','MC-869',3250,2860,false,0,0,'Imagem de Índio Caboclo M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 48 x 17 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Índio Caboclo M em gesso (48 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,23,18,2300),
('catolicos','Cruz Sagrada Família','cruz-sagrada-familia-37x20','37 x 20 cm','870','MC-870',1950,1560,false,0,0,'Cruz Sagrada Família em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 37 x 20 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cruz Sagrada Família em gesso (37 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,26,20,2400),
('vasos-e-colunas','Castiçal Duplo','castical-duplo-16x18','16 x 18 cm','863','MC-863',1300,1040,false,0,0,'Castiçal Duplo é um castiçal em gesso que dá um ar clássico à mesa e ao altar. Peça média, com 16 x 18 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Castiçal Duplo em gesso (16 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,22,17,850),
('esoterico','Baphomet','baphomet-80x38','80 x 38 cm','862','MC-862',32500,29900,false,0,0,'Baphomet em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça grande, com 80 x 38 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Baphomet em gesso (80 x 38 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',86,44,33,17950),
('decoracao','Acrobata','acrobata-25x17','25 x 17 cm','874','MC-874',1560,1300,false,0,0,'Acrobata em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça média, com 25 x 17 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Acrobata em gesso (25 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,23,18,1250),
('decoracao','Prato','prato-03x20','03 x 20 cm','877','MC-877',910,650,false,0,0,'Prato em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 03 x 20 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Prato em gesso (03 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,12,9,200),
('esoterico','Venus Concha G','venus-concha-g-36x12','36 x 12 cm','864','MC-864',1950,1560,false,0,0,'Venus Concha G em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça grande, com 36 x 12 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Venus Concha G em gesso (36 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,18,14,950),
('umbanda-candomble','Quadro Exu Bara','quadro-exu-bara-34x16','34 x 16 cm','876','MC-876',1560,1300,false,0,0,'Quadro Exu Bara: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Exu Bara em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('vasos-e-colunas','Vasinho Bolinha','vasinho-bolinha-16x13','16 x 13 cm','868','MC-868',1560,1300,false,0,0,'Vasinho Bolinha: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça média, com 16 x 13 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho Bolinha em gesso (16 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',22,19,15,550),
('decoracao','Torso Masculino','torso-masculino-21x12','21 x 12 cm','872','MC-872',1560,1300,false,0,0,'Torso Masculino em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 21 x 12 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Torso Masculino em gesso (21 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,18,14,600),
('vasos-e-colunas','Vasinho Marajoara','vasinho-marajoara-11x07','11 x 07 cm','207','MC-207',650,520,false,0,0,'Vasinho Marajoara: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça pequena, com 11 x 07 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho Marajoara em gesso (11 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,13,12,250),
('catolicos','N.S. Aparecida','n-s-aparecida-20x10','20 x 10 cm','784','MC-784',1300,1040,false,5490,3840,'Imagem de N.S. Aparecida em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 20 x 10 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N.S. Aparecida em gesso (20 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,16,13,450),
('catolicos','Mini Quadro Espirito Santo','mini-quadro-espirito-santo-14x14','14 x 14 cm','520','MC-520',910,650,false,0,0,'Mini Quadro Espirito Santo: quadro em relevo de gesso, feito para ir direto na parede. Peça pequena, com 14 x 14 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Quadro Espirito Santo em gesso (14 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,20,9,400),
('vasos-e-colunas','Vaso Coruja P','vaso-coruja-p-59x32','59 x 32 cm','182','MC-182',4550,3900,false,0,0,'Vaso Coruja P é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 59 x 32 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Coruja P em gesso (59 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',65,38,28,9450),
('vasos-e-colunas','Vasinho Liso','vasinho-liso-12x8','12 x 8 cm','208','MC-208',650,520,false,0,0,'Vasinho Liso: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça pequena, com 12 x 8 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho Liso em gesso (12 x 8 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',18,14,12,250),
('catolicos','Quadro Espirito Santo G','quadro-espirito-santo-g-48x48','48 x 48 cm','036','MC-036',3250,2600,false,0,0,'Quadro Espirito Santo G é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 48 x 48 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Espirito Santo G em gesso (48 x 48 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,54,9,2900),
('catolicos','N.S. Aparecida','n-s-aparecida-13x09','13 x 09 cm','796','MC-796',650,390,false,0,0,'Imagem de N.S. Aparecida em gesso, com feições delicadas e detalhes bem marcados. Peça pequena, com 13 x 09 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N.S. Aparecida em gesso (13 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,15,12,300),
('cachorros-gatos','Cachorro Pastor Alemão','cachorro-pastor-alemao-31x33','31 x 33 cm','298','MC-298',1300,910,false,0,0,'Cachorro Pastor Alemão em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 31 x 33 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Pastor Alemão em gesso (31 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,37,28,5050),
('cachorros-gatos','Gato Pontudo','gato-pontudo-45x15','45 x 15 cm','342','MC-342',1560,1300,false,0,0,'Gato Pontudo em gesso, para quem ama cachorros e gatos. Peça grande, com 45 x 15 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gato Pontudo em gesso (45 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,21,16,1700),
('personagens','Hulk G','hulk-g-45x35','45 x 35 cm','423','MC-423',3250,2860,false,0,0,'Hulk G em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 45 x 35 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Hulk G em gesso (45 x 35 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,41,30,8650),
('catolicos','N.S. Aparecida','n-s-aparecida-16x09','16 x 09 cm','785','MC-785',910,650,false,0,0,'Imagem de N.S. Aparecida em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 16 x 09 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N.S. Aparecida em gesso (16 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',22,15,12,350),
('umbanda-candomble','Santa Sara Kali','santa-sara-kali-21x06','21 x 06 cm','849','MC-849',1300,1040,false,0,0,'Imagem de Santa Sara Kali em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 21 x 06 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Santa Sara Kali em gesso (21 x 06 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,12,12,300),
('catolicos','Quadro Santa Ceia','quadro-santa-ceia-24x30','24 x 30 cm','840','MC-840',1300,1040,false,0,0,'Quadro Santa Ceia é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça média, com 24 x 30 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Santa Ceia em gesso (24 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,30,9,1000),
('umbanda-candomble','Oxum P','oxum-p-23x08','23 x 08 cm','838','MC-838',1300,1040,false,0,0,'Oxum P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 23 x 08 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxum P em gesso (23 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,14,12,400),
('umbanda-candomble','Ogum P','ogum-p-22x12','22 x 12 cm','839','MC-839',1300,1040,false,0,0,'Ogum P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 22 x 12 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ogum P em gesso (22 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,18,14,650),
('catolicos','N. S. Desatadora dos Nós','n-s-desatadora-dos-nos-20x08','20 x 08 cm','848','MC-848',1300,1040,false,0,0,'Imagem de N. S. Desatadora dos Nós em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 20 x 08 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N. S. Desatadora dos Nós em gesso (20 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,14,12,350),
('animais','Leão Sentado M','leao-sentado-m-40x18','40 x 18 cm','844','MC-844',5200,4550,false,0,0,'Leão Sentado M em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 40 x 18 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Leão Sentado M em gesso (40 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,24,19,2150),
('umbanda-candomble','Indio Caboclo','indio-caboclo-73x19','73 x 19 cm','841','MC-841',7150,6500,false,0,0,'Imagem de Indio Caboclo em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 73 x 19 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Indio Caboclo em gesso (73 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',79,25,19,4200),
('umbanda-candomble','Iemanja G','iemanja-g-62x26','62 x 26 cm','852','MC-852',6500,5850,false,0,0,'Imagem de Iemanja G em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 62 x 26 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanja G em gesso (62 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',68,32,24,6600),
('umbanda-candomble','Exu Caveira','exu-caveira-63x20','63 x 20 cm','843','MC-843',6500,5850,false,0,0,'Exu Caveira em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 63 x 20 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Caveira em gesso (63 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',69,26,20,4050),
('personagens','Cozinheiro','cozinheiro-27x11','27 x 11 cm','845','MC-845',1560,1300,false,0,0,'Cozinheiro em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 27 x 11 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cozinheiro em gesso (27 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,17,14,650),
('vasos-e-colunas','Coluna Pequena Básica','coluna-pequena-basica-26x16','26 x 16 cm','856','MC-856',1950,1560,false,0,0,'Coluna Pequena Básica é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça média, com 26 x 16 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Pequena Básica em gesso (26 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,22,17,1150),
('vasos-e-colunas','Coluna Sextavada','coluna-sextavada-59x20','59 x 20 cm','853','MC-853',4550,3900,false,0,0,'Coluna Sextavada: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico. Peça grande, com 59 x 20 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Sextavada em gesso (59 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',65,26,20,3800),
('vasos-e-colunas','Coluna Media Basica','coluna-media-basica-41x21','41 x 21 cm','855','MC-855',3250,2600,false,0,0,'Coluna Media Basica é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 41 x 21 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Media Basica em gesso (41 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',47,27,21,2950),
('vasos-e-colunas','Coluna Egipcia','coluna-egipcia-77x21','77 x 21 cm','854','MC-854',5200,4550,false,0,0,'Coluna Egipcia é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 77 x 21 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Egipcia em gesso (77 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',83,27,21,5350),
('vasos-e-colunas','Coluna com Pilastras','coluna-com-pilastras-45x20','45 x 20 cm','851','MC-851',3250,2600,false,0,0,'Coluna com Pilastras: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico. Peça grande, com 45 x 20 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna com Pilastras em gesso (45 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,26,20,2900),
('umbanda-candomble','Cigana Dançando','cigana-dancando-50x19','50 x 19 cm','850','MC-850',3250,2860,false,0,0,'Cigana Dançando em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 50 x 19 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigana Dançando em gesso (50 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,25,19,2900),
('catolicos','Aparecida Gota','aparecida-gota-14x09','14 x 09 cm','846','MC-846',1300,1040,false,0,0,'Aparecida Gota em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça pequena, com 14 x 09 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Aparecida Gota em gesso (14 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,15,12,300),
('catolicos','Anjinha','anjinha-12x15','12 x 15 cm','847','MC-847',910,650,false,0,0,'Anjinha em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça pequena, com 12 x 15 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Anjinha em gesso (12 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,18,14,500),
('budas-oriental','Samurai','samurai-25x12','25 x 12 cm','836','MC-836',1560,1300,false,0,0,'Samurai em gesso: peça de inspiração oriental que combina com cantos de meditação, salas e escritórios. Peça média, com 25 x 12 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Samurai em gesso (25 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,18,14,700),
('esoterico','Pirâmide PP','piramide-pp-05x05','05 x 05 cm','821','MC-821',390,260,false,0,0,'Pirâmide PP em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça pequena, com 05 x 05 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pirâmide PP em gesso (05 x 05 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,11,200),
('decoracao','Pilates','pilates-17x25','17 x 25 cm','831','MC-831',1560,1300,false,0,0,'Pilates em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça média, com 17 x 25 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pilates em gesso (17 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,23,18,1250),
('decoracao','Pensador','pensador-18x17','18 x 17 cm','832','MC-832',1560,1300,false,0,0,'Pensador em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 18 x 17 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pensador em gesso (18 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,23,18,950),
('esoterico','Mulher com Lobo','mulher-com-lobo-27x15','27 x 15 cm','835','MC-835',1560,1300,false,0,0,'Mulher com Lobo em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça média, com 27 x 15 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mulher com Lobo em gesso (27 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,21,16,1100),
('decoracao','Moldura Para Espelho','moldura-para-espelho-32x26','32 x 26 cm','820','MC-820',1950,1560,false,0,0,'Moldura Para Espelho em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça grande, com 32 x 26 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Moldura Para Espelho em gesso (32 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,32,9,1150),
('catolicos','Mini Santa Ceia','mini-santa-ceia-04x07','04 x 07 cm','834','MC-834',390,260,false,0,0,'Mini Santa Ceia em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça pequena, com 04 x 07 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Santa Ceia em gesso (04 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,10,200),
('esoterico','Mago','mago-26x18','26 x 18 cm','825','MC-825',1950,1560,false,0,0,'Mago em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça média, com 26 x 18 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mago em gesso (26 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,24,19,1450),
('vasos-e-colunas','Coluna Robusta P','coluna-robusta-p-40x30','40 x 30 cm','823','MC-823',4550,3900,false,0,0,'Coluna Robusta P: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico. Peça grande, com 40 x 30 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Robusta P em gesso (40 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,36,27,5700),
('vasos-e-colunas','Coluna Robusta M','coluna-robusta-m-60x20','60 x 20 cm','822','MC-822',5200,4550,false,0,0,'Coluna Robusta M é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 60 x 20 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Robusta M em gesso (60 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,26,20,3850),
('etnias','Casal de Africanos M','casal-de-africanos-m-42x20','42 x 20 cm','824','MC-824',2600,2340,false,0,0,'Casal de Africanos M em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 42 x 20 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Casal de Africanos M em gesso (42 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,26,20,2750),
('etnias','Carranca','carranca-22x07','22 x 07 cm','833','MC-833',1560,1300,false,0,0,'Carranca em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça média, com 22 x 07 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Carranca em gesso (22 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,13,12,350),
('esoterico','Bruxa','bruxa-33x16','33 x 16 cm','826','MC-826',1950,1560,false,0,0,'Bruxa em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça grande, com 33 x 16 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bruxa em gesso (33 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,22,17,1450),
('etnias','Africana Sentada','africana-sentada-24x12','24 x 12 cm','827','MC-827',1560,1300,false,0,0,'Africana Sentada em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça média, com 24 x 12 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana Sentada em gesso (24 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,18,14,700),
('budas-oriental','Sete Deuses da Sorte','sete-deuses-da-sorte-13x20','13 x 20 cm','819','MC-819',1560,1300,false,0,0,'Sete Deuses da Sorte em gesso, para trazer calma e equilíbrio à decoração. Peça média, com 13 x 20 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sete Deuses da Sorte em gesso (13 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,19,15,650),
('catolicos','São Sebastião','sao-sebastiao-39x10','39 x 10 cm','813','MC-813',1950,1560,false,0,0,'Imagem de São Sebastião em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 39 x 10 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São Sebastião em gesso (39 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,16,13,750),
('umbanda-candomble','Iansã M','iansa-m-40x13','40 x 13 cm','817','MC-817',1950,1560,false,0,0,'Iansã M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 40 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iansã M em gesso (40 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,19,15,1200),
('umbanda-candomble','Cabocla','cabocla-50x16','50 x 16 cm','816','MC-816',3250,2860,false,0,0,'Imagem de Cabocla em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 50 x 16 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabocla em gesso (50 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,22,17,2100),
('umbanda-candomble','Cigana M','cigana-m-39x11','39 x 11 cm','814','MC-814',1950,1560,false,0,0,'Cigana M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 39 x 11 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigana M em gesso (39 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,17,14,850),
('umbanda-candomble','Oxum G','oxum-g-60x20','60 x 20 cm','805','MC-805',6500,5850,false,0,0,'Oxum G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 60 x 20 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxum G em gesso (60 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,26,20,3850),
('umbanda-candomble','Índio Pena Branca','indio-pena-branca-48x13','48 x 13 cm','815','MC-815',3250,2860,false,0,0,'Imagem de Índio Pena Branca em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 48 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Índio Pena Branca em gesso (48 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,19,15,1400),
('umbanda-candomble','Iemanja Braços Abertos G','iemanja-bracos-abertos-g-42x19','42 x 19 cm','837','MC-837',4550,3900,false,0,0,'Iemanja Braços Abertos G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 42 x 19 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanja Braços Abertos G em gesso (42 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,25,19,2500),
('umbanda-candomble','Cigano','cigano-27x08','27 x 08 cm','829','MC-829',1560,1300,false,0,0,'Cigano em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 27 x 08 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigano em gesso (27 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,14,12,450),
('umbanda-candomble','Cigana P','cigana-p-28x10','28 x 10 cm','830','MC-830',1300,1040,false,7990,5590,'Cigana P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 28 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigana P em gesso (28 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,16,13,600),
('umbanda-candomble','Cabocla M','cabocla-m-30x10','30 x 10 cm','828','MC-828',1560,1300,false,0,0,'Cabocla M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 30 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabocla M em gesso (30 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,16,13,600),
('umbanda-candomble','Quadro Oxumarê','quadro-oxumare-34x16','34 x 16 cm','818','MC-818',1560,1300,false,0,0,'Quadro Oxumarê: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Oxumarê em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Oxum M','oxum-m-40x12','40 x 12 cm','808','MC-808',1950,1560,false,14990,10490,'Imagem de Oxum M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 40 x 12 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxum M em gesso (40 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,18,14,1050),
('umbanda-candomble','Oxala M','oxala-m-53x35','53 x 35 cm','812','MC-812',6500,5850,false,0,0,'Imagem de Oxala M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 53 x 35 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxala M em gesso (53 x 35 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',59,41,30,10150),
('umbanda-candomble','Omolu M','omolu-m-41x12','41 x 12 cm','806','MC-806',1950,1560,false,0,0,'Omolu M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 41 x 12 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Omolu M em gesso (41 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',47,18,14,1050),
('umbanda-candomble','Maria Farrapo','maria-farrapo-42x12','42 x 12 cm','810','MC-810',1950,1560,false,0,0,'Maria Farrapo em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 42 x 12 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Maria Farrapo em gesso (42 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,18,14,1100),
('umbanda-candomble','Dama da Noite','dama-da-noite-58x15','58 x 15 cm','811','MC-811',6500,5850,false,0,0,'Imagem de Dama da Noite em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 58 x 15 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Dama da Noite em gesso (58 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',64,21,16,2150),
('umbanda-candomble','Omolu G','omolu-g-62x20','62 x 20 cm','809','MC-809',6500,5850,false,0,0,'Omolu G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 62 x 20 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Omolu G em gesso (62 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',68,26,20,3950),
('umbanda-candomble','Iemanjá G','iemanja-g-60x16','60 x 16 cm','802','MC-802',6500,5850,false,0,0,'Imagem de Iemanjá G em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 60 x 16 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanjá G em gesso (60 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,22,17,2500),
('umbanda-candomble','Cigano G','cigano-g-63x18','63 x 18 cm','798','MC-798',6500,5850,false,0,0,'Cigano G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 63 x 18 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigano G em gesso (63 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',69,24,19,3300),
('umbanda-candomble','Cigana G','cigana-g-60x32','60 x 32 cm','799','MC-799',6500,5850,false,0,0,'Cigana G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 60 x 32 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigana G em gesso (60 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,38,28,9600),
('umbanda-candomble','Boiadeiro G','boiadeiro-g-85x30','85 x 30 cm','801','MC-801',19500,16900,false,0,0,'Boiadeiro G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 85 x 30 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Boiadeiro G em gesso (85 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',91,36,27,11950),
('umbanda-candomble','Zé Pilintra M','ze-pilintra-m-43x13','43 x 13 cm','803','MC-803',1950,1560,false,14990,10490,'Imagem de Zé Pilintra M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 43 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Zé Pilintra M em gesso (43 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,19,15,1250),
('umbanda-candomble','Xango G','xango-g-60x24','60 x 24 cm','804','MC-804',6500,5850,false,0,0,'Xango G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 60 x 24 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Xango G em gesso (60 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,30,23,5450),
('umbanda-candomble','Tranca Rua G','tranca-rua-g-60x26','60 x 26 cm','800','MC-800',6500,5850,false,0,0,'Imagem de Tranca Rua G em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 60 x 26 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tranca Rua G em gesso (60 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,32,24,6400),
('umbanda-candomble','Oxumarê','oxumare-60x20','60 x 20 cm','807','MC-807',6500,5850,false,0,0,'Imagem de Oxumarê em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 60 x 20 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxumarê em gesso (60 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,26,20,3850),
('umbanda-candomble','Tranca Rua','tranca-rua-24x17','24 x 17 cm','788','MC-788',1950,1560,false,0,0,'Imagem de Tranca Rua em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 24 x 17 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tranca Rua em gesso (24 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,23,18,1200),
('catolicos','São Miguel Arcanjo M','sao-miguel-arcanjo-m-30x18','30 x 18 cm','782','MC-782',1950,1560,false,7990,5590,'Imagem de São Miguel Arcanjo M em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 30 x 18 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São Miguel Arcanjo M em gesso (30 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,24,19,1650),
('catolicos','Quadro Espirito Santo M','quadro-espirito-santo-m-29x29','29 x 29 cm','797','MC-797',1950,1560,false,0,0,'Quadro Espirito Santo M: quadro em relevo de gesso, feito para ir direto na parede. Peça média, com 29 x 29 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Espirito Santo M em gesso (29 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,35,9,1150),
('catolicos','São José','sao-jose-29x10','29 x 10 cm','781','MC-781',1560,1300,false,0,0,'São José em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 29 x 10 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São José em gesso (29 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,16,13,600),
('futebol','Taça da Copa G','taca-da-copa-g-36x13','36 x 13 cm','773','MC-773',1950,1560,false,0,0,'Taça da Copa G em gesso: presente certeiro para quem vive o futebol. Peça grande, com 36 x 13 cm (altura x largura). Vai bem no escritório, no quarto, no bar de casa e na área do churrasco.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Taça da Copa G em gesso (36 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,19,15,1100),
('catolicos','São Gabriel','sao-gabriel-20x09','20 x 09 cm','789','MC-789',1300,1040,false,0,0,'Imagem de São Gabriel em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 20 x 09 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São Gabriel em gesso (20 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,15,12,400),
('catolicos','São Rafael','sao-rafael-20x08','20 x 08 cm','790','MC-790',1300,1040,false,0,0,'São Rafael em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 20 x 08 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São Rafael em gesso (20 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,14,12,350),
('esoterico','Quadro Lilith','quadro-lilith-20x10','20 x 10 cm','775','MC-775',1300,1040,false,0,0,'Quadro Lilith: quadro em relevo de gesso, feito para ir direto na parede. Peça média, com 20 x 10 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Lilith em gesso (20 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,16,9,400),
('esoterico','Quadro Deusa Freya','quadro-deusa-freya-21x08','21 x 08 cm','777','MC-777',1300,1040,false,0,0,'Quadro Deusa Freya: quadro em relevo de gesso, feito para ir direto na parede. Peça média, com 21 x 08 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Deusa Freya em gesso (21 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,14,9,350),
('esoterico','Quadro Baphomet','quadro-baphomet-17x08','17 x 08 cm','776','MC-776',1300,1040,false,0,0,'Quadro Baphomet é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça média, com 17 x 08 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Baphomet em gesso (17 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,14,9,300),
('umbanda-candomble','Obaluae','obaluae-20x11','20 x 11 cm','779','MC-779',1300,1040,false,0,0,'Obaluae em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 20 x 11 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Obaluae em gesso (20 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,17,14,500),
('catolicos','Mini Sagrada Família','mini-sagrada-familia-13x09','13 x 09 cm','786','MC-786',910,650,false,0,0,'Imagem de Mini Sagrada Família em gesso, com feições delicadas e detalhes bem marcados. Peça pequena, com 13 x 09 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Sagrada Família em gesso (13 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,15,12,300),
('umbanda-candomble','Exu do Ouro P','exu-do-ouro-p-21x08','21 x 08 cm','783','MC-783',1300,1040,false,0,0,'Imagem de Exu do Ouro P em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 21 x 08 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu do Ouro P em gesso (21 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,14,12,350),
('umbanda-candomble','Congar','congar-32x24','32 x 24 cm','792','MC-792',2600,2340,false,0,0,'Congar em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 32 x 24 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Congar em gesso (32 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,30,23,3000),
('animais','Leitão','leitao-18x14','18 x 14 cm','768','MC-768',1300,1040,false,0,0,'Leitão em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 18 x 14 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Leitão em gesso (18 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,20,16,700),
('umbanda-candomble','Cosme e Damião','cosme-e-damiao-44x11','44 x 11 cm','794','MC-794',3900,3120,false,0,0,'Cosme e Damião em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 44 x 11 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cosme e Damião em gesso (44 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,17,14,950),
('umbanda-candomble','Iemanjá P','iemanja-p-21x10','21 x 10 cm','787','MC-787',1300,1040,false,0,0,'Imagem de Iemanjá P em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 21 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanjá P em gesso (21 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,16,13,450),
('umbanda-candomble','Exu Marabo','exu-marabo-50x20','50 x 20 cm','778','MC-778',3900,3250,false,0,0,'Imagem de Exu Marabo em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 50 x 20 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Marabo em gesso (50 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,26,20,3200),
('etnias','Indio Chefe P','indio-chefe-p-16x11','16 x 11 cm','774','MC-774',910,650,false,0,0,'Indio Chefe P em gesso, peça de decoração com traços culturais marcantes. Peça média, com 16 x 11 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Indio Chefe P em gesso (16 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',22,17,14,450),
('umbanda-candomble','Bahiana','bahiana-22x18','22 x 18 cm','780','MC-780',1950,1560,false,8490,5940,'Bahiana em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 22 x 18 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bahiana em gesso (22 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,24,19,1250),
('umbanda-candomble','Mini Machado','mini-machado-10x06','10 x 06 cm','791','MC-791',520,260,false,0,0,'Mini Machado em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça pequena, com 10 x 06 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Machado em gesso (10 x 06 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,12,200),
('decoracao','Menina Vasinho','menina-vasinho-10x08','10 x 08 cm','795','MC-795',780,520,false,0,0,'Menina Vasinho é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça pequena, com 10 x 08 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Menina Vasinho em gesso (10 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,14,12,250),
('futebol','Taça da Copa P','taca-da-copa-p-15x06','15 x 06 cm','772','MC-772',910,650,false,0,0,'Taça da Copa P em gesso, para torcedores que levam o time para a decoração. Peça pequena, com 15 x 06 cm (altura x largura). Vai bem no escritório, no quarto, no bar de casa e na área do churrasco.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Taça da Copa P em gesso (15 x 06 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,12,12,250),
('umbanda-candomble','Tranca Rua','tranca-rua-21x06','21 x 06 cm','760','MC-760',1300,1040,false,0,0,'Imagem de Tranca Rua em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 21 x 06 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tranca Rua em gesso (21 x 06 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,12,12,300),
('umbanda-candomble','Rosa Caveira','rosa-caveira-24x10','24 x 10 cm','764','MC-764',1560,1300,false,0,0,'Rosa Caveira em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 24 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Rosa Caveira em gesso (24 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,16,13,500),
('umbanda-candomble','Pombagira Na Coluna','pombagira-na-coluna-35x10','35 x 10 cm','734','MC-734',2080,1820,false,0,0,'Pombagira Na Coluna: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico. Peça grande, com 35 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pombagira Na Coluna em gesso (35 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,16,13,700),
('umbanda-candomble','Pombagira do Cabaré','pombagira-do-cabare-21x10','21 x 10 cm','761','MC-761',1300,1040,false,0,0,'Pombagira do Cabaré em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 21 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pombagira do Cabaré em gesso (21 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,16,13,450),
('umbanda-candomble','Pombagira 7 saias','pombagira-7-saias-60x37','60 x 37 cm','770','MC-770',6500,5850,false,0,0,'Imagem de Pombagira 7 saias em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 60 x 37 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pombagira 7 saias em gesso (60 x 37 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,43,32,12800),
('umbanda-candomble','Ogum G','ogum-g-70x25','70 x 25 cm','769','MC-769',7150,6500,false,0,0,'Ogum G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 70 x 25 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ogum G em gesso (70 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',76,31,24,6900),
('umbanda-candomble','Oxum P','oxum-p-23x08-762','23 x 08 cm','762','MC-762',1300,1040,false,0,0,'Oxum P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 23 x 08 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxum P em gesso (23 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,14,12,400),
('umbanda-candomble','Nanã','nana-21x10','21 x 10 cm','759','MC-759',1300,1040,false,0,0,'Imagem de Nanã em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 21 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Nanã em gesso (21 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,16,13,450),
('umbanda-candomble','Maria Padilha P','maria-padilha-p-22x07','22 x 07 cm','763','MC-763',1300,1040,false,0,0,'Maria Padilha P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 22 x 07 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Maria Padilha P em gesso (22 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,13,12,350),
('umbanda-candomble','Maria Navalha P','maria-navalha-p-23x06','23 x 06 cm','765','MC-765',1300,1040,false,0,0,'Maria Navalha P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 23 x 06 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Maria Navalha P em gesso (23 x 06 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,12,12,350),
('umbanda-candomble','Exu Guardião P','exu-guardiao-p-21x09','21 x 09 cm','758','MC-758',1300,1040,false,0,0,'Imagem de Exu Guardião P em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 21 x 09 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Guardião P em gesso (21 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,15,12,400),
('umbanda-candomble','Cabocla Jurema','cabocla-jurema-16x14','16 x 14 cm','750','MC-750',1300,1040,false,0,0,'Imagem de Cabocla Jurema em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 16 x 14 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabocla Jurema em gesso (16 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',22,20,16,650),
('umbanda-candomble','Boiadeiro','boiadeiro-21x18','21 x 18 cm','730','MC-730',2080,1820,false,8490,5940,'Imagem de Boiadeiro em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 21 x 18 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Boiadeiro em gesso (21 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,24,19,1200),
('umbanda-candomble','Santa Sara Kali','santa-sara-kali-23x15','23 x 15 cm','748','MC-748',1560,1300,false,0,0,'Imagem de Santa Sara Kali em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 23 x 15 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Santa Sara Kali em gesso (23 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,21,16,950),
('catolicos','Sagrado Coração de Jesus P','sagrado-coracao-de-jesus-p-39x13','39 x 13 cm','074','MC-074',1950,1560,false,0,0,'Imagem de Sagrado Coração de Jesus P em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 39 x 13 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sagrado Coração de Jesus P em gesso (39 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,19,15,1150),
('catolicos','Sagrada Família Busto','sagrada-familia-busto-19x13','19 x 13 cm','740','MC-740',1560,1300,false,0,0,'Sagrada Família Busto: busto em gesso com acabamento escultórico, peça de destaque para estante, mesa ou ateliê. Peça média, com 19 x 13 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sagrada Família Busto em gesso (19 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,19,15,650),
('catolicos','Quadro de Anjo','quadro-de-anjo-35x25','35 x 25 cm','742','MC-742',2210,1950,false,0,0,'Quadro de Anjo é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 35 x 25 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro de Anjo em gesso (35 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,31,9,1200),
('catolicos','Ns. Aparecida Manto Detalhado P','ns-aparecida-manto-detalhado-p-34x20','34 x 20 cm','046','MC-046',1950,1560,false,9990,6990,'Imagem de Ns. Aparecida Manto Detalhado P em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 34 x 20 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. Aparecida Manto Detalhado P em gesso (34 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,26,20,2250),
('catolicos','N.S. Aparecida Grávida PP','n-s-aparecida-gravida-pp-15x07','15 x 07 cm','752','MC-752',910,650,false,0,0,'Imagem de N.S. Aparecida Grávida PP em gesso, com feições delicadas e detalhes bem marcados. Peça pequena, com 15 x 07 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N.S. Aparecida Grávida PP em gesso (15 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,13,12,300),
('catolicos','N. S de Fátima P','n-s-de-fatima-p-17x08','17 x 08 cm','757','MC-757',1560,1300,false,0,0,'Imagem de N. S de Fátima P em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 17 x 08 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N. S de Fátima P em gesso (17 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,14,12,300),
('catolicos','Jesus meditando','jesus-meditando-21x15','21 x 15 cm','755','MC-755',1560,1300,false,0,0,'Imagem de Jesus meditando em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 21 x 15 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Jesus meditando em gesso (21 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,21,16,850),
('catolicos','Eliseu','eliseu-21x10','21 x 10 cm','766','MC-766',1560,1300,false,0,0,'Eliseu em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 21 x 10 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Eliseu em gesso (21 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,16,13,450),
('catolicos','Crucifixo M','crucifixo-m-39x24','39 x 24 cm','741','MC-741',1560,1300,false,0,0,'Crucifixo M em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 39 x 24 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Crucifixo M em gesso (39 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,30,23,3600),
('animais','Touro da Moeda sem base','touro-da-moeda-sem-base-28x44','28 x 44 cm','747','MC-747',4160,3900,false,0,0,'Touro da Moeda sem base em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 28 x 44 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Touro da Moeda sem base em gesso (28 x 44 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,34,26,5450),
('animais','Elefante com moedas P','elefante-com-moedas-p-20x18','20 x 18 cm','745','MC-745',1950,1560,false,0,0,'Elefante com moedas P em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 20 x 18 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante com moedas P em gesso (20 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,24,19,1150),
('animais','Corujão no Galho','corujao-no-galho-52x41','52 x 41 cm','746','MC-746',4550,3900,false,0,0,'Corujão no Galho em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 52 x 41 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Corujão no Galho em gesso (52 x 41 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',58,47,35,13600),
('animais','Corujão G','corujao-g-54x38','54 x 38 cm','318','MC-318',4550,3900,false,0,0,'Corujão G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 54 x 38 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Corujão G em gesso (54 x 38 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',60,44,33,12150),
('cachorros-gatos','Cachorro Pug G','cachorro-pug-g-29x36','29 x 36 cm','771','MC-771',1950,1560,false,0,0,'Cachorro Pug G em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 29 x 36 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Pug G em gesso (29 x 36 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,35,26,4800),
('animais','Boi Estilo Zebu PP','boi-estilo-zebu-pp-22x30','22 x 30 cm','743','MC-743',1950,1560,false,0,0,'Boi Estilo Zebu PP em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 22 x 30 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Boi Estilo Zebu PP em gesso (22 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,28,21,2400),
('animais','Boi Estilo Rural PP','boi-estilo-rural-pp-21x28','21 x 28 cm','744','MC-744',1950,1560,false,0,0,'Boi Estilo Rural PP em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 21 x 28 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Boi Estilo Rural PP em gesso (21 x 28 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,27,21,2050),
('etnias','Casal Africano Baby','casal-africano-baby-15x09','15 x 09 cm','751','MC-751',1140,910,false,0,0,'Casal Africano Baby em gesso, peça de decoração com traços culturais marcantes. Peça pequena, com 15 x 09 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Casal Africano Baby em gesso (15 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,15,12,350),
('budas-oriental','Buda com Elefante','buda-com-elefante-13x11','13 x 11 cm','753','MC-753',1140,910,false,0,0,'Buda com Elefante em gesso, para trazer calma e equilíbrio à decoração. Peça pequena, com 13 x 11 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Buda com Elefante em gesso (13 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,17,14,400),
('budas-oriental','Buda','buda-26x16','26 x 16 cm','754','MC-754',1560,1300,false,0,0,'Buda em gesso, para trazer calma e equilíbrio à decoração. Peça média, com 26 x 16 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Buda em gesso (26 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,22,17,1150),
('budas-oriental','Ganesha','ganesha-14x11','14 x 11 cm','749','MC-749',910,650,false,0,0,'Ganesha em gesso: peça de inspiração oriental que combina com cantos de meditação, salas e escritórios. Peça pequena, com 14 x 11 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ganesha em gesso (14 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,17,14,400),
('esoterico','Deusa Gaia','deusa-gaia-17x12','17 x 12 cm','756','MC-756',1560,1300,false,0,0,'Deusa Gaia em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça média, com 17 x 12 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deusa Gaia em gesso (17 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,18,14,500),
('personagens','Bluey','bluey-19x15','19 x 15 cm','733','MC-733',1300,910,false,0,0,'Bluey em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 19 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bluey em gesso (19 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,21,16,800),
('cachorros-gatos','Gatinho na Caixa','gatinho-na-caixa-17x13','17 x 13 cm','739','MC-739',1300,910,false,0,0,'Gatinho na Caixa em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 17 x 13 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gatinho na Caixa em gesso (17 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,19,15,600),
('personagens','Ursinho Com Gorro','ursinho-com-gorro-09x06','09 x 06 cm','732','MC-732',650,390,false,0,0,'Ursinho Com Gorro em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça pequena, com 09 x 06 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ursinho Com Gorro em gesso (09 x 06 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,12,200),
('vasos-e-colunas','Vaso Taça G','vaso-taca-g-50x35','50 x 35 cm','731','MC-731',4550,3900,false,0,0,'Vaso Taça G é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 50 x 35 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Taça G em gesso (50 x 35 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,41,30,9600),
('vasos-e-colunas','Vaso Taça Imperial','vaso-taca-imperial-29x24','29 x 24 cm','738','MC-738',2210,1950,false,0,0,'Vaso Taça Imperial é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça média, com 29 x 24 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Taça Imperial em gesso (29 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,30,23,2700),
('personagens','Busto Segredo','busto-segredo-32x12','32 x 12 cm','737','MC-737',2210,1950,false,0,0,'Busto Segredo é um busto em gesso de linhas clássicas, muito usado em decoração e como modelo de desenho. Peça grande, com 32 x 12 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto Segredo em gesso (32 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,18,14,850),
('decoracao','Maça','maca-13x12','13 x 12 cm','767','MC-767',1300,910,false,0,0,'Maça em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça pequena, com 13 x 12 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Maça em gesso (13 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,18,14,450),
('budas-oriental','Daruma Japonês','daruma-japones-10x10','10 x 10 cm','736','MC-736',1300,910,false,0,0,'Daruma Japonês em gesso, para trazer calma e equilíbrio à decoração. Peça pequena, com 10 x 10 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Daruma Japonês em gesso (10 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,16,13,300),
('umbanda-candomble','Iemanja GG','iemanja-gg-96x58','96 x 58 cm','716','MC-716',52000,52000,false,0,0,'Imagem de Iemanja GG em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 96 x 58 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanja GG em gesso (96 x 58 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',102,64,47,30000),
('umbanda-candomble','Mandala Oxossi','mandala-oxossi-34x34','34 x 34 cm','722','MC-722',2600,2210,false,0,0,'Mandala Oxossi é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Oxossi em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('umbanda-candomble','Mandala Xangô','mandala-xango-34x34','34 x 34 cm','719','MC-719',2600,2210,false,0,0,'Mandala Xangô: mandala em relevo de gesso para parede, com desenho simétrico e cheio de detalhes. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Xangô em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('umbanda-candomble','Mandala Ogum','mandala-ogum-34x34','34 x 34 cm','721','MC-721',2600,2210,false,0,0,'Mandala Ogum: mandala em relevo de gesso para parede, com desenho simétrico e cheio de detalhes. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Ogum em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('umbanda-candomble','Mandala Oxum','mandala-oxum-34x34','34 x 34 cm','728','MC-728',2600,2210,false,0,0,'Mandala Oxum: mandala em relevo de gesso para parede, com desenho simétrico e cheio de detalhes. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Oxum em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('umbanda-candomble','Mandala Zé Pilintra','mandala-ze-pilintra-34x34','34 x 34 cm','720','MC-720',2600,2210,false,0,0,'Mandala Zé Pilintra é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Zé Pilintra em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('umbanda-candomble','Mandala Nana','mandala-nana-34x34','34 x 34 cm','726','MC-726',2600,2210,false,0,0,'Mandala Nana: mandala em relevo de gesso para parede, com desenho simétrico e cheio de detalhes. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Nana em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('umbanda-candomble','Mandala Iemanjá','mandala-iemanja-34x34','34 x 34 cm','725','MC-725',2600,2210,false,0,0,'Mandala Iemanjá é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Iemanjá em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('umbanda-candomble','Mandala Iansã','mandala-iansa-34x34','34 x 34 cm','724','MC-724',2600,2210,false,0,0,'Mandala Iansã: mandala em relevo de gesso para parede, com desenho simétrico e cheio de detalhes. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Iansã em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('esoterico','Mandala Deusa Tríplice','mandala-deusa-triplice-34x34','34 x 34 cm','727','MC-727',2600,2210,false,0,0,'Mandala Deusa Tríplice é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Deusa Tríplice em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('umbanda-candomble','Mandala Obaluaê','mandala-obaluae-34x34','34 x 34 cm','723','MC-723',2600,2210,false,0,0,'Mandala Obaluaê é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 34 x 34 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala Obaluaê em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('catolicos','Pomba Divino Espirito Santo','pomba-divino-espirito-santo-24x32','24 x 32 cm','718','MC-718',1560,1300,false,0,0,'Pomba Divino Espirito Santo em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 24 x 32 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pomba Divino Espirito Santo em gesso (24 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,30,23,3000),
('vasos-e-colunas','Peanha M','peanha-m-21x18','21 x 18 cm','717','MC-717',1560,1300,false,0,0,'Peanha M: peanha de gesso, o suporte de parede para apoiar imagens de santos e orixás. Peça média, com 21 x 18 cm (altura x largura). Deixa a imagem em destaque e protegida, no alto da parede.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Peanha M em gesso (21 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,24,19,1200),
('vasos-e-colunas','Vaso Coruja G','vaso-coruja-g-76x40','76 x 40 cm','183','MC-183',7150,6500,false,0,0,'Vaso Coruja G: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 76 x 40 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Coruja G em gesso (76 x 40 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',82,46,34,18850),
('vasos-e-colunas','Vasinho Canelado','vasinho-canelado-10x07','10 x 07 cm','729','MC-729',910,650,false,0,0,'Vasinho Canelado é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça pequena, com 10 x 07 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho Canelado em gesso (10 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,13,12,250),
('personagens','Capitão América Baby','capitao-america-baby-21x08','21 x 08 cm','709','MC-709',1040,780,false,0,0,'Capitão América Baby em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 21 x 08 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Capitão América Baby em gesso (21 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,14,12,350),
('animais','Capivara Cofre','capivara-cofre-25x14','25 x 14 cm','706','MC-706',1300,910,false,0,0,'Capivara Cofre é um cofrinho em gesso que vira enfeite na estante e presente certeiro. Peça média, com 25 x 14 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Capivara Cofre em gesso (25 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,20,16,900),
('personagens','Homem Ferro Cofre','homem-ferro-cofre-33x20','33 x 20 cm','705','MC-705',1300,910,false,0,0,'Homem Ferro Cofre: cofrinho de gesso, decorativo e útil ao mesmo tempo. Peça grande, com 33 x 20 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Homem Ferro Cofre em gesso (33 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,26,20,2200),
('natal-datas','Mini Árvore de Natal','mini-arvore-de-natal-10x07','10 x 07 cm','712','MC-712',780,520,false,0,0,'Mini Árvore de Natal em gesso: decoração temática que volta todo ano para a estante e a mesa. Peça pequena, com 10 x 07 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Árvore de Natal em gesso (10 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,13,12,250),
('decoracao','Cantinho do Churrasco','cantinho-do-churrasco-20x40','20 x 40 cm','708','MC-708',2600,1950,false,0,0,'Cantinho do Churrasco em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 20 x 40 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cantinho do Churrasco em gesso (20 x 40 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,26,20,2600),
('umbanda-candomble','Tranca Rua P','tranca-rua-p-17x06','17 x 06 cm','715','MC-715',910,650,false,0,0,'Tranca Rua P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 17 x 06 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tranca Rua P em gesso (17 x 06 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,12,12,300),
('catolicos','Sagrada Família','sagrada-familia-24x25','24 x 25 cm','710','MC-710',3250,2860,false,13490,9440,'Sagrada Família em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 24 x 25 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sagrada Família em gesso (24 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,30,23,2350),
('umbanda-candomble','Quadro Ossain','quadro-ossain-34x16','34 x 16 cm','713','MC-713',1560,1300,false,0,0,'Quadro Ossain é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Ossain em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Quadro Obá','quadro-oba-34x16','34 x 16 cm','714','MC-714',1560,1300,false,0,0,'Quadro Obá: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Obá em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('natal-datas','Presépio','presepio-25x73','25 x 73 cm','711','MC-711',11700,10400,false,0,0,'Presépio é um presépio em gesso, tradicional e cheio de significado para o Natal. Peça grande, com 25 x 73 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Presépio em gesso (25 x 73 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',79,31,24,7150),
('catolicos','Mandala São Jorge G','mandala-sao-jorge-g-47x47','47 x 47 cm','707','MC-707',3900,3250,false,0,0,'Mandala São Jorge G é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 47 x 47 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala São Jorge G em gesso (47 x 47 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',53,53,9,2800),
('catolicos','Ns. Aparecida Manto Liso M','ns-aparecida-manto-liso-m-38x16','38 x 16 cm','042','MC-042',1950,1560,false,0,0,'Imagem de Ns. Aparecida Manto Liso M em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 38 x 16 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. Aparecida Manto Liso M em gesso (38 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,22,17,1650),
('personagens','Labubu','labubu-15x07','15 x 07 cm','697','MC-697',910,650,false,0,0,'Labubu em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça pequena, com 15 x 07 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Labubu em gesso (15 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,13,12,300),
('personagens','Capivara Juca','capivara-juca-17x13','17 x 13 cm','704','MC-704',910,650,false,0,0,'Capivara Juca em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 17 x 13 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Capivara Juca em gesso (17 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,19,15,600),
('umbanda-candomble','Cabaré dos Malandros','cabare-dos-malandros-23x23','23 x 23 cm','695','MC-695',3250,2860,false,0,0,'Cabaré dos Malandros em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 23 x 23 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabaré dos Malandros em gesso (23 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,29,22,2000),
('vasos-e-colunas','Pedestal Marajoara','pedestal-marajoara-57x23','57 x 23 cm','190','MC-190',4550,3900,false,0,0,'Pedestal Marajoara: pedestal de gesso para dar destaque a imagens, vasos e arranjos. Peça grande, com 57 x 23 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pedestal Marajoara em gesso (57 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',63,29,22,4800),
('vasos-e-colunas','Coluna Grega','coluna-grega-62x25','62 x 25 cm','687','MC-687',4550,3900,false,0,0,'Coluna Grega: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico. Peça grande, com 62 x 25 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Grega em gesso (62 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',68,31,24,6100),
('animais','Quadro Tucano','quadro-tucano-31x16','31 x 16 cm','701','MC-701',1560,1300,false,0,0,'Quadro Tucano: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 31 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Tucano em gesso (31 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,22,9,750),
('animais','Quadro Coruja','quadro-coruja-31x19','31 x 19 cm','700','MC-700',1560,1300,false,0,0,'Quadro Coruja: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 31 x 19 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Coruja em gesso (31 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,25,9,850),
('animais','Quadro Arara','quadro-arara-53x18','53 x 18 cm','702','MC-702',1560,1300,false,0,0,'Quadro Arara: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 53 x 18 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Arara em gesso (53 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',59,24,9,1300),
('animais','Pantera P','pantera-p-48x22','48 x 22 cm','699','MC-699',5200,4550,false,0,0,'Pantera P em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 48 x 22 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pantera P em gesso (48 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,28,21,3700),
('animais','Moldura Leão','moldura-leao-43x33','43 x 33 cm','698','MC-698',3900,3250,false,0,0,'Moldura Leão em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 43 x 33 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Moldura Leão em gesso (43 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,39,9,1850),
('animais','Leao Sentado G','leao-sentado-g-73x62','73 x 62 cm','694','MC-694',23400,19500,false,0,0,'Leao Sentado G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 73 x 62 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Leao Sentado G em gesso (73 x 62 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',79,68,49,30000),
('cachorros-gatos','Cachorro Bem Vindo','cachorro-bem-vindo-20x15','20 x 15 cm','703','MC-703',1300,1040,false,0,0,'Cachorro Bem Vindo em gesso, para quem ama cachorros e gatos. Peça média, com 20 x 15 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Bem Vindo em gesso (20 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,21,16,850),
('animais','Família de corujinhas','familia-de-corujinhas-14x15','14 x 15 cm','685','MC-685',1300,910,false,0,0,'Família de corujinhas em gesso, escultura de animal com detalhes bem trabalhados. Peça pequena, com 14 x 15 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Família de corujinhas em gesso (14 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,20,16,600),
('budas-oriental','Cabeça de Buda G','cabeca-de-buda-g-48x22','48 x 22 cm','691','MC-691',5850,5200,false,0,0,'Cabeça de Buda G em gesso, para trazer calma e equilíbrio à decoração. Peça grande, com 48 x 22 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabeça de Buda G em gesso (48 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,28,21,3700),
('umbanda-candomble','Exu Mirim Brasinha Menino','exu-mirim-brasinha-menino-65x30','65 x 30 cm','689','MC-689',10400,9100,false,0,0,'Imagem de Exu Mirim Brasinha Menino em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 65 x 30 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Mirim Brasinha Menino em gesso (65 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,36,27,9150),
('umbanda-candomble','Exu Mirim Brasinha Menina','exu-mirim-brasinha-menina-65x30','65 x 30 cm','690','MC-690',10400,9100,false,0,0,'Imagem de Exu Mirim Brasinha Menina em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 65 x 30 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Mirim Brasinha Menina em gesso (65 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,36,27,9150),
('catolicos','São Jorge G','sao-jorge-g-60x44','60 x 44 cm','686','MC-686',10400,9100,false,0,0,'São Jorge G em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 60 x 44 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São Jorge G em gesso (60 x 44 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,50,37,18050),
('umbanda-candomble','Pombagira G','pombagira-g-60x18','60 x 18 cm','688','MC-688',6500,5850,false,0,0,'Pombagira G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 60 x 18 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pombagira G em gesso (60 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,24,19,3150),
('animais','Cágado','cagado-13x28','13 x 28 cm','667','MC-667',1950,1560,false,0,0,'Cágado em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 13 x 28 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cágado em gesso (13 x 28 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,19,15,850),
('animais','Pato','pato-28x23','28 x 23 cm','668','MC-668',1950,1560,false,0,0,'Pato em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 28 x 23 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pato em gesso (28 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,29,22,2450),
('animais','Tatu','tatu-19x35','19 x 35 cm','673','MC-673',1950,1560,false,0,0,'Tatu em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 19 x 35 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tatu em gesso (19 x 35 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,25,19,2100),
('animais','Cabeça de Boi P','cabeca-de-boi-p-25x23','25 x 23 cm','678','MC-678',1950,1560,false,0,0,'Cabeça de Boi P em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 25 x 23 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabeça de Boi P em gesso (25 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,29,22,2200),
('personagens','Coringa Cofre','coringa-cofre-30x17','30 x 17 cm','413','MC-413',1300,910,false,0,0,'Coringa Cofre: cofrinho de gesso, decorativo e útil ao mesmo tempo. Peça média, com 30 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coringa Cofre em gesso (30 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,23,18,1500),
('personagens','Rei Leão','rei-leao-43x55','43 x 55 cm','628','MC-628',4550,3900,false,0,0,'Rei Leão em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 43 x 55 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Rei Leão em gesso (43 x 55 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',61,49,36,15800),
('personagens','Naruto Cofre','naruto-cofre-30x17','30 x 17 cm','684','MC-684',1300,910,false,0,0,'Naruto Cofre é um cofrinho em gesso que vira enfeite na estante e presente certeiro. Peça média, com 30 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Naruto Cofre em gesso (30 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,23,18,1500),
('decoracao','Moeda','moeda-23x20','23 x 20 cm','672','MC-672',1300,910,false,0,0,'Moeda em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 23 x 20 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Moeda em gesso (23 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,26,20,1550),
('personagens','Groot Pai e Filho','groot-pai-e-filho-47x17','47 x 17 cm','662','MC-662',1950,1560,false,0,0,'Groot Pai e Filho em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 47 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Groot Pai e Filho em gesso (47 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',53,23,18,2250),
('personagens','Groot M','groot-m-27x17','27 x 17 cm','658','MC-658',1560,1300,false,0,0,'Groot M em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 27 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Groot M em gesso (27 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,23,18,1350),
('personagens','Groot com Radio','groot-com-radio-12x10','12 x 10 cm','669','MC-669',650,390,false,0,0,'Groot com Radio em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça pequena, com 12 x 10 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Groot com Radio em gesso (12 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',18,16,13,350),
('personagens','Goku P','goku-p-24x13','24 x 13 cm','663','MC-663',1040,780,false,0,0,'Goku P em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 24 x 13 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Goku P em gesso (24 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,19,15,750),
('personagens','Cabeça Homem de Ferro','cabeca-homem-de-ferro-24x15','24 x 15 cm','656','MC-656',1300,910,false,0,0,'Cabeça Homem de Ferro em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 24 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabeça Homem de Ferro em gesso (24 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,21,16,1000),
('personagens','Cabeça Homem Aranha','cabeca-homem-aranha-22x14','22 x 14 cm','655','MC-655',1300,910,false,0,0,'Cabeça Homem Aranha em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 22 x 14 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabeça Homem Aranha em gesso (22 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,20,16,800),
('personagens','Cabeça Batman','cabeca-batman-26x15','26 x 15 cm','657','MC-657',1300,910,false,0,0,'Cabeça Batman em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 26 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabeça Batman em gesso (26 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,21,16,1050),
('personagens','Branca de Neve e os 7 Anões','branca-de-neve-e-os-7-anoes',null,null,'MC-BRANCA-DE-NEVE-E-OS-',3250,2600,false,0,0,'Branca de Neve e os 7 Anões em gesso, personagem querido para decorar o quarto, a estante ou a festa. Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Branca de Neve e os 7 Anões em gesso, crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,18,14,600),
('personagens','Vegeta P','vegeta-p-43x17','43 x 17 cm','659','MC-659',1950,1560,false,0,0,'Vegeta P em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 43 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vegeta P em gesso (43 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,23,18,2050),
('natal-datas','Abóbora Halloween','abobora-halloween-20x15','20 x 15 cm','496','MC-496',1300,1040,false,0,0,'Abóbora Halloween em gesso, peça para deixar a casa no clima da data. Peça média, com 20 x 15 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Abóbora Halloween em gesso (20 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,21,16,850),
('etnias','Índio Chefe','indio-chefe-32x25','32 x 25 cm','619','MC-619',2600,2340,false,0,0,'Índio Chefe em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 32 x 25 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Índio Chefe em gesso (32 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,31,24,3200),
('esoterico','Dragão','dragao-30x62','30 x 62 cm','615','MC-615',3900,3250,false,0,0,'Dragão em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça grande, com 30 x 62 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Dragão em gesso (30 x 62 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',68,36,27,8750),
('esoterico','Deusa da Vitória','deusa-da-vitoria-16x10','16 x 10 cm','631','MC-631',1560,1300,false,0,0,'Deusa da Vitória em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça média, com 16 x 10 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deusa da Vitória em gesso (16 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',22,16,13,400),
('esoterico','Deusa da Fortuna','deusa-da-fortuna-30x11','30 x 11 cm','630','MC-630',1560,1300,false,0,0,'Deusa da Fortuna em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça média, com 30 x 11 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deusa da Fortuna em gesso (30 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,17,14,700),
('esoterico','Tutankamon','tutankamon-22x16','22 x 16 cm','679','MC-679',1950,1560,false,0,0,'Tutankamon em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça média, com 22 x 16 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tutankamon em gesso (22 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,22,17,1000),
('etnias','Quadro Índia e o Lobo','quadro-india-e-o-lobo-35x27','35 x 27 cm','620','MC-620',2210,1950,false,0,0,'Quadro Índia e o Lobo é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 35 x 27 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Índia e o Lobo em gesso (35 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,33,9,1300),
('etnias','Mascara Tribal Carranca','mascara-tribal-carranca-48x12','48 x 12 cm','626','MC-626',2600,2210,false,0,0,'Mascara Tribal Carranca: máscara decorativa de gesso para parede, com traços marcantes. Peça grande, com 48 x 12 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Tribal Carranca em gesso (48 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,18,9,850),
('etnias','Mascara Tiki Tribal','mascara-tiki-tribal-33x18','33 x 18 cm','627','MC-627',2600,2210,false,0,0,'Mascara Tiki Tribal: máscara decorativa de gesso para parede, com traços marcantes. Peça grande, com 33 x 18 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Tiki Tribal em gesso (33 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,24,9,850),
('catolicos','Ns. Aparecida Manto Liso M','ns-aparecida-manto-liso-m-38x16-2','38 x 16 cm',null,'MC-NS-APARECIDA-MANTO-L',1300,1040,false,0,0,'Imagem de Ns. Aparecida Manto Liso M em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 38 x 16 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. Aparecida Manto Liso M em gesso (38 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,22,17,1650),
('umbanda-candomble','Quadro Exu Marabô','quadro-exu-marabo-34x16','34 x 16 cm','666','MC-666',1560,1300,false,0,0,'Quadro Exu Marabô é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Exu Marabô em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Oxala P','oxala-p-22x16','22 x 16 cm','670','MC-670',1300,1040,false,0,0,'Oxala P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 22 x 16 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxala P em gesso (22 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,22,17,1000),
('umbanda-candomble','Exu Guardião','exu-guardiao-40x19','40 x 19 cm','680','MC-680',1950,1560,false,0,0,'Exu Guardião em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 40 x 19 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Guardião em gesso (40 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,25,19,2350),
('umbanda-candomble','Exu do Ouro','exu-do-ouro-40x15','40 x 15 cm','682','MC-682',1950,1560,false,0,0,'Imagem de Exu do Ouro em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 40 x 15 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu do Ouro em gesso (40 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,21,16,1550),
('umbanda-candomble','Tata Caveira M','tata-caveira-m-41x18','41 x 18 cm','683','MC-683',3900,3250,false,0,0,'Imagem de Tata Caveira M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 41 x 18 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tata Caveira M em gesso (41 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',47,24,19,2200),
('umbanda-candomble','Tranca Rua das Almas','tranca-rua-das-almas-53x20','53 x 20 cm','681','MC-681',3900,3250,false,0,0,'Imagem de Tranca Rua das Almas em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 53 x 20 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tranca Rua das Almas em gesso (53 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',59,26,20,3400),
('umbanda-candomble','Xangô P','xango-p-22x10','22 x 10 cm','671','MC-671',1300,1040,false,0,0,'Imagem de Xangô P em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 22 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Xangô P em gesso (22 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,16,13,500),
('catolicos','São Jorge M','sao-jorge-m-33x29','33 x 29 cm','057','MC-057',2860,2600,false,11990,8390,'Imagem de São Jorge M em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 33 x 29 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São Jorge M em gesso (33 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,35,26,4400),
('catolicos','Santa Pastorina','santa-pastorina-11x4','11 x 4 cm','674','MC-674',650,390,false,0,0,'Imagem de Santa Pastorina em gesso, com feições delicadas e detalhes bem marcados. Peça pequena, com 11 x 4 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Santa Pastorina em gesso (11 x 4 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,12,10,200),
('catolicos','Quadro São Miguel Arcanjo','quadro-sao-miguel-arcanjo-29x20','29 x 20 cm','677','MC-677',1560,1300,false,0,0,'Quadro São Miguel Arcanjo é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça média, com 29 x 20 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro São Miguel Arcanjo em gesso (29 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,26,9,850),
('umbanda-candomble','Quadro Exu Tranca Rua','quadro-exu-tranca-rua-34x16','34 x 16 cm','665','MC-665',1560,1300,false,0,0,'Quadro Exu Tranca Rua é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Exu Tranca Rua em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('decoracao','Asas de Anjo com Coração','asas-de-anjo-com-coracao-7x9','7 x 9 cm','675','MC-675',520,260,false,0,0,'Asas de Anjo com Coração em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça pequena, com 7 x 9 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Asas de Anjo com Coração em gesso (7 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,13,12,250),
('catolicos','Santa com Flores','santa-com-flores-11x8','11 x 8 cm','676','MC-676',520,260,false,0,0,'Santa com Flores em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça pequena, com 11 x 8 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Santa com Flores em gesso (11 x 8 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,14,12,250),
('umbanda-candomble','Zé Pilintra M','ze-pilintra-m-63x20','63 x 20 cm','616','MC-616',6500,5850,false,0,0,'Imagem de Zé Pilintra M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 63 x 20 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Zé Pilintra M em gesso (63 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',69,26,20,4050),
('umbanda-candomble','Zé Pilintra G','ze-pilintra-g-120x40','120 x 40 cm','636','MC-636',52000,52000,false,0,0,'Zé Pilintra G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 120 x 40 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Zé Pilintra G em gesso (120 x 40 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',126,46,34,29700),
('catolicos','Quadro Cruz Cristo','quadro-cruz-cristo-43x29','43 x 29 cm','618','MC-618',2210,1950,false,0,0,'Quadro Cruz Cristo é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 43 x 29 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Cruz Cristo em gesso (43 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,35,9,1650),
('catolicos','Quadro São Bento','quadro-sao-bento-32x32','32 x 32 cm','617','MC-617',2210,1950,false,0,0,'Quadro São Bento é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 32 x 32 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro São Bento em gesso (32 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,38,9,1350),
('umbanda-candomble','Quadro Oxossi','quadro-oxossi-34x16','34 x 16 cm','625','MC-625',1560,1300,false,0,0,'Quadro Oxossi é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Oxossi em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Quadro Nana','quadro-nana-34x16','34 x 16 cm','624','MC-624',1560,1300,false,0,0,'Quadro Nana: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Nana em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Preto Velho G','preto-velho-g-60x22','60 x 22 cm','660','MC-660',6500,5850,false,0,0,'Imagem de Preto Velho G em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 60 x 22 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Preto Velho G em gesso (60 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,28,21,4600),
('umbanda-candomble','Preta Velha G','preta-velha-g-58x21','58 x 21 cm','661','MC-661',6500,5850,false,0,0,'Preta Velha G em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 58 x 21 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Preta Velha G em gesso (58 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',64,27,21,4100),
('umbanda-candomble','Iansã P','iansa-p-23x09','23 x 09 cm','643','MC-643',1300,1040,false,0,0,'Imagem de Iansã P em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 23 x 09 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iansã P em gesso (23 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,15,12,450),
('umbanda-candomble','Exu','exu-32x13','32 x 13 cm','644','MC-644',1560,1300,false,0,0,'Imagem de Exu em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 32 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu em gesso (32 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,19,15,1000),
('animais','Elefante Livro','elefante-livro-56x22','56 x 22 cm','639','MC-639',4390,3510,true,0,0,'Elefante Livro em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 56 x 22 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Livro em gesso (56 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',62,28,21,4300),
('cachorros-gatos','Mini American Bully Lingua','mini-american-bully-lingua-14x24','14 x 24 cm','647','MC-647',980,780,true,0,0,'Mini American Bully Lingua em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 14 x 24 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini American Bully Lingua em gesso (14 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,20,16,850),
('cachorros-gatos','Mini American Bully','mini-american-bully-14x24','14 x 24 cm','646','MC-646',980,780,true,0,0,'Mini American Bully em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 14 x 24 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini American Bully em gesso (14 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,20,16,850),
('animais','Mascara Boi','mascara-boi-42x32','42 x 32 cm','649','MC-649',4060,3250,true,0,0,'Mascara Boi é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque. Peça grande, com 42 x 32 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Boi em gesso (42 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,38,9,1750),
('animais','Kit Pintinhos','kit-pintinhos-13x13','13 x 13 cm','651','MC-651',3250,2600,true,0,0,'Kit Pintinhos: kit de peças em gesso que combinam entre si. Peça pequena, com 13 x 13 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kit Pintinhos em gesso (13 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,19,15,500),
('animais','Jabuti','jabuti-30x21','30 x 21 cm','652','MC-652',1950,1560,true,0,0,'Jabuti em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 30 x 21 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Jabuti em gesso (30 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,27,21,2200),
('animais','Gavião G','gaviao-g-49x27','49 x 27 cm','613','MC-613',3580,2860,true,0,0,'Gavião G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 49 x 27 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gavião G em gesso (49 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',55,33,25,5650),
('animais','Gavião Asas Abertas M','gaviao-asas-abertas-m-42x22','42 x 22 cm','614','MC-614',3580,2860,true,0,0,'Gavião Asas Abertas M em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 42 x 22 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gavião Asas Abertas M em gesso (42 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,28,21,3300),
('cachorros-gatos','Gato em pé','gato-em-pe-23x27','23 x 27 cm','640','MC-640',1620,1300,true,0,0,'Gato em pé em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 23 x 27 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gato em pé em gesso (23 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,29,22,2350),
('animais','Galinha','galinha-25x24','25 x 24 cm','650','MC-650',1140,910,true,0,0,'Galinha em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 25 x 24 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Galinha em gesso (25 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,30,23,2350),
('animais','Camaleão','camaleao-36x18','36 x 18 cm','654','MC-654',1620,1300,true,0,0,'Camaleão em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 36 x 18 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Camaleão em gesso (36 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,24,19,1950),
('animais','Boi G','boi-g-38x53','38 x 53 cm','638','MC-638',4390,3510,true,0,0,'Boi G em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 38 x 53 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Boi G em gesso (38 x 53 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',59,44,33,11950),
('animais','Touro Decorado','touro-decorado-39x52','39 x 52 cm','637','MC-637',5200,4160,true,0,0,'Touro Decorado em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 39 x 52 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Touro Decorado em gesso (39 x 52 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',58,45,33,12350),
('animais','Sapo M','sapo-m-14x23','14 x 23 cm','653','MC-653',1140,910,true,0,0,'Sapo M em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 14 x 23 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sapo M em gesso (14 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,20,16,850),
('animais','Sapinho P','sapinho-p-10x15','10 x 15 cm','648','MC-648',980,780,true,0,0,'Sapinho P em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça pequena, com 10 x 15 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sapinho P em gesso (10 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,16,13,400),
('animais','Rinoceronte','rinoceronte-22x45','22 x 45 cm','642','MC-642',4390,3510,true,0,0,'Rinoceronte em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 22 x 45 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Rinoceronte em gesso (22 x 45 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,28,21,3500),
('cachorros-gatos','Mini Husky Siberiano','mini-husky-siberiano-17x14','17 x 14 cm','645','MC-645',980,780,true,0,0,'Mini Husky Siberiano em gesso, para quem ama cachorros e gatos. Peça média, com 17 x 14 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Husky Siberiano em gesso (17 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,20,16,650),
('vasos-e-colunas','Kit Porta Joias + Vaso + Bandeja','kit-porta-joias-vaso-bandeja-11x18','11 x 18 cm','641','MC-641',1950,1560,false,0,0,'Kit Porta Joias + Vaso + Bandeja: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça média, com 11 x 18 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kit Porta Joias + Vaso + Bandeja em gesso (11 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,17,14,500),
('animais','Mini Leão','mini-leao-6x5','6 x 5 cm','633','MC-633',320,260,false,0,0,'Mini Leão em gesso, escultura de animal com detalhes bem trabalhados. Peça pequena, com 6 x 5 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Leão em gesso (6 x 5 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,11,200),
('decoracao','Mini Ursinho','mini-ursinho-7x6','7 x 6 cm','632','MC-632',320,260,false,0,0,'Mini Ursinho em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça pequena, com 7 x 6 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Ursinho em gesso (7 x 6 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,12,200),
('esoterico','Mini Caveira Cobra','mini-caveira-cobra-5x4','5 x 4 cm','635','MC-635',320,260,false,0,0,'Mini Caveira Cobra em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça pequena, com 5 x 4 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Caveira Cobra em gesso (5 x 4 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,10,200),
('decoracao','Mini Davi','mini-davi-5x4','5 x 4 cm','634','MC-634',320,260,false,0,0,'Mini Davi em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça pequena, com 5 x 4 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Davi em gesso (5 x 4 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,10,200),
('decoracao','Casal Abraçado','casal-abracado-29x17','29 x 17 cm','629','MC-629',1950,1560,false,0,0,'Casal Abraçado em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 29 x 17 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Casal Abraçado em gesso (29 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,23,18,1450),
('esoterico','Chapéu de Bruxa','chapeu-de-bruxa-5x5','5 x 5 cm','622','MC-622',320,260,false,0,0,'Chapéu de Bruxa em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça pequena, com 5 x 5 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Chapéu de Bruxa em gesso (5 x 5 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,11,200),
('decoracao','Mascara Venezza','mascara-venezza-50x25','50 x 25 cm','621','MC-621',2440,1950,false,0,0,'Mascara Venezza é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque. Peça grande, com 50 x 25 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Venezza em gesso (50 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,31,9,1650),
('decoracao','Rosa Porta Cigarros','rosa-porta-cigarros-02x08','02 x 08 cm','603','MC-603',320,260,false,0,0,'Rosa Porta Cigarros em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça pequena, com 02 x 08 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Rosa Porta Cigarros em gesso (02 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,8,200),
('decoracao','Pinha','pinha-36x22','36 x 22 cm','601','MC-601',2920,2340,false,0,0,'Pinha em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 36 x 22 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pinha em gesso (36 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,28,21,2850),
('vasos-e-colunas','Vaso Florido','vaso-florido-58x26','58 x 26 cm','664','MC-664',4880,3900,false,0,0,'Vaso Florido: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 58 x 26 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Florido em gesso (58 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',64,32,24,6200),
('vasos-e-colunas','Castiçal Alto','castical-alto-42x19','42 x 19 cm','599','MC-599',2440,1950,false,0,0,'Castiçal Alto é um castiçal em gesso que dá um ar clássico à mesa e ao altar. Peça grande, com 42 x 19 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Castiçal Alto em gesso (42 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,25,19,2500),
('vasos-e-colunas','Castiçal Baixo','castical-baixo-08x11','08 x 11 cm','600','MC-600',810,650,false,0,0,'Castiçal Baixo: castiçal de gesso para velas, ótimo em mesas, altares e decoração de eventos. Peça pequena, com 08 x 11 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Castiçal Baixo em gesso (08 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,14,12,250),
('catolicos','Ns. De Fátima','ns-de-fatima-66x20','66 x 20 cm','051','MC-051',3900,3250,false,0,0,'Ns. De Fátima em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 66 x 20 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. De Fátima em gesso (66 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',72,26,20,4200),
('catolicos','Ns. Aparecida Manto Detalhado G','ns-aparecida-manto-detalhado-g-62x28','62 x 28 cm','045','MC-045',3900,3250,false,0,0,'Imagem de Ns. Aparecida Manto Detalhado G em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 62 x 28 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. Aparecida Manto Detalhado G em gesso (62 x 28 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',68,34,26,7650),
('umbanda-candomble','Indio Caboclo','indio-caboclo-35x13','35 x 13 cm','006','MC-006',1560,1300,false,9990,6990,'Imagem de Indio Caboclo em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 35 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Indio Caboclo em gesso (35 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,19,15,1050),
('umbanda-candomble','Exu Caveira Com Capuz','exu-caveira-com-capuz-24x9','24 x 9 cm','011','MC-011',1300,1040,false,0,0,'Imagem de Exu Caveira Com Capuz em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 24 x 9 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Caveira Com Capuz em gesso (24 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,15,12,450),
('umbanda-candomble','Capitão do Mar','capitao-do-mar-23x7','23 x 7 cm','482','MC-482',1300,1040,false,0,0,'Capitão do Mar em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 23 x 7 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Capitão do Mar em gesso (23 x 7 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,13,12,350),
('esoterico','Venus da Concha','venus-da-concha-31x09','31 x 09 cm','604','MC-604',1560,1300,false,0,0,'Venus da Concha em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça grande, com 31 x 09 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Venus da Concha em gesso (31 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,15,12,550),
('esoterico','Mão de Fátima / Hamsá','mao-de-fatima-hamsa-36x34','36 x 34 cm','494','MC-494',2340,2080,false,0,0,'Mão de Fátima / Hamsá em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça grande, com 36 x 34 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mão de Fátima / Hamsá em gesso (36 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,40,30,6550),
('budas-oriental','Mandala de Ganesha','mandala-de-ganesha-38x38','38 x 38 cm','93','MC-93',2340,2080,false,0,0,'Mandala de Ganesha: mandala em relevo de gesso para parede, com desenho simétrico e cheio de detalhes. Peça grande, com 38 x 38 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala de Ganesha em gesso (38 x 38 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,44,9,1900),
('umbanda-candomble','Madame de Turbante Aberto','madame-de-turbante-aberto-40x15','40 x 15 cm','111','MC-111',1950,1560,false,0,0,'Madame de Turbante Aberto em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 40 x 15 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Madame de Turbante Aberto em gesso (40 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,21,16,1550),
('decoracao','Davi Base Quadrada','davi-base-quadrada-31x18','31 x 18 cm','605','MC-605',1950,1560,false,0,0,'Davi Base Quadrada em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 31 x 18 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Davi Base Quadrada em gesso (31 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,24,19,1700),
('etnias','Cabeça Africana','cabeca-africana-29x16','29 x 16 cm','543','MC-543',2210,1950,false,0,0,'Cabeça Africana em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça média, com 29 x 16 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabeça Africana em gesso (29 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,22,17,1300),
('animais','Urso','urso-25x20','25 x 20 cm','563','MC-563',1300,910,false,0,0,'Urso em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 25 x 20 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Urso em gesso (25 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,26,20,1700),
('personagens','Unicórnio','unicornio-18x15','18 x 15 cm','331','MC-331',1040,780,false,0,0,'Unicórnio em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 18 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Unicórnio em gesso (18 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,21,16,750),
('personagens','Super Man GG','super-man-gg-80x28','80 x 28 cm','553','MC-553',9100,7800,false,0,0,'Super Man GG em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 80 x 28 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Super Man GG em gesso (80 x 28 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',86,34,26,9800),
('personagens','Stormtrooper','stormtrooper-82x26','82 x 26 cm','567','MC-567',9100,7800,false,0,0,'Stormtrooper em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 82 x 26 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Stormtrooper em gesso (82 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',88,32,24,8700),
('personagens','Stitch G','stitch-g-33x30','33 x 30 cm','612','MC-612',3250,2600,false,0,0,'Stitch G em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 33 x 30 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Stitch G em gesso (33 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,36,27,4700),
('personagens','Stitch Cofre','stitch-cofre-28x15','28 x 15 cm','538','MC-538',1300,910,false,0,0,'Stitch Cofre: cofrinho de gesso, decorativo e útil ao mesmo tempo. Peça média, com 28 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Stitch Cofre em gesso (28 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,21,16,1100),
('personagens','Skye Patrulha Canina','skye-patrulha-canina-25x17','25 x 17 cm','503','MC-503',1300,910,false,0,0,'Skye Patrulha Canina em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 25 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Skye Patrulha Canina em gesso (25 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,23,18,1250),
('personagens','Princesa Elsa – Frozen','princesa-elsa-frozen-22x10','22 x 10 cm','610','MC-610',1300,910,false,0,0,'Princesa Elsa – Frozen em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 22 x 10 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Princesa Elsa – Frozen em gesso (22 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,16,13,500),
('personagens','Princesa Ana – Frozen','princesa-ana-frozen-22x10','22 x 10 cm','611','MC-611',1300,910,false,0,0,'Princesa Ana – Frozen em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 22 x 10 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Princesa Ana – Frozen em gesso (22 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,16,13,500),
('personagens','Porquinho Pua','porquinho-pua-23x17','23 x 17 cm','550','MC-550',1300,910,false,0,0,'Porquinho Pua em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 23 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porquinho Pua em gesso (23 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,23,18,1150),
('personagens','Patati','patati-35x13','35 x 13 cm','539','MC-539',1300,910,false,0,0,'Patati em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 35 x 13 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Patati em gesso (35 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,19,15,1050),
('personagens','Patata','patata-35x13','35 x 13 cm','540','MC-540',1300,910,false,0,0,'Patata em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 35 x 13 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Patata em gesso (35 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,19,15,1050),
('personagens','Marshall Patrulha Canina','marshall-patrulha-canina-25x16','25 x 16 cm','504','MC-504',1300,910,false,0,0,'Marshall Patrulha Canina em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 25 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Marshall Patrulha Canina em gesso (25 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,22,17,1150),
('personagens','Marsha','marsha-25x13','25 x 13 cm','562','MC-562',1300,910,false,0,0,'Marsha em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 25 x 13 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Marsha em gesso (25 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,19,15,800),
('personagens','Kratos GG','kratos-gg-75x52','75 x 52 cm','556','MC-556',9100,7800,false,0,0,'Kratos GG em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 75 x 52 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kratos GG em gesso (75 x 52 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',81,58,42,30000),
('personagens','Hulk Ragnarok','hulk-ragnarok-63x32','63 x 32 cm','552','MC-552',9100,7800,false,0,0,'Hulk Ragnarok em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 63 x 32 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Hulk Ragnarok em gesso (63 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',69,38,28,10100),
('personagens','Hulk M','hulk-m-45x18','45 x 18 cm','537','MC-537',2340,1950,false,0,0,'Hulk M em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 45 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Hulk M em gesso (45 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,24,19,2400),
('personagens','Homem Aranha GG','homem-aranha-gg-75x29','75 x 29 cm','554','MC-554',9100,7800,false,0,0,'Homem Aranha GG em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 75 x 29 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Homem Aranha GG em gesso (75 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',81,35,26,9850),
('personagens','Groot PP','groot-pp-14x9','14 x 9 cm','502','MC-502',910,650,false,0,0,'Groot PP em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça pequena, com 14 x 9 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Groot PP em gesso (14 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,15,12,300),
('personagens','Groot GG','groot-gg-78x26','78 x 26 cm','535','MC-535',9100,7800,false,0,0,'Groot GG em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 78 x 26 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Groot GG em gesso (78 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',84,32,24,8250),
('personagens','Groot Cofre','groot-cofre-30x16','30 x 16 cm','424','MC-424',1300,910,false,0,0,'Groot Cofre: cofrinho de gesso, decorativo e útil ao mesmo tempo. Peça média, com 30 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Groot Cofre em gesso (30 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,22,17,1350),
('personagens','Funko Pop Hulk','funko-pop-hulk-26x15','26 x 15 cm','559','MC-559',1300,910,false,0,0,'Funko Pop Hulk em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 26 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Funko Pop Hulk em gesso (26 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,21,16,1050),
('personagens','Funko Pop Homem Aranha','funko-pop-homem-aranha-22x13','22 x 13 cm','558','MC-558',1300,910,false,0,0,'Funko Pop Homem Aranha em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 22 x 13 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Funko Pop Homem Aranha em gesso (22 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,19,15,700),
('personagens','Funko Pop HellBoy','funko-pop-hellboy-23x16','23 x 16 cm','561','MC-561',1300,910,false,0,0,'Funko Pop HellBoy em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 23 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Funko Pop HellBoy em gesso (23 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,22,17,1050),
('personagens','Funko Pop Capitão América','funko-pop-capitao-america-22x16','22 x 16 cm','560','MC-560',1300,910,false,0,0,'Funko Pop Capitão América em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 22 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Funko Pop Capitão América em gesso (22 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,22,17,1000),
('personagens','Funko Pop Batman','funko-pop-batman-24x13','24 x 13 cm','557','MC-557',1300,910,false,0,0,'Funko Pop Batman em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 24 x 13 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Funko Pop Batman em gesso (24 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,19,15,750),
('personagens','Darth Vader','darth-vader-80x25','80 x 25 cm','566','MC-566',9100,7800,false,0,0,'Darth Vader em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 80 x 25 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Darth Vader em gesso (80 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',86,31,24,7850),
('personagens','Coringa GG','coringa-gg-77x36','77 x 36 cm','551','MC-551',9100,7800,false,0,0,'Coringa GG em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 77 x 36 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coringa GG em gesso (77 x 36 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',83,42,31,15500),
('personagens','Chucky','chucky-21x17','21 x 17 cm','501','MC-501',1300,910,false,0,0,'Chucky em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 21 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Chucky em gesso (21 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,23,18,1100),
('personagens','Chase Patrulha Canina','chase-patrulha-canina-24x11','24 x 11 cm','505','MC-505',1300,910,false,0,0,'Chase Patrulha Canina em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 24 x 11 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Chase Patrulha Canina em gesso (24 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,17,14,600),
('personagens','Batman GG','batman-gg-81x30','81 x 30 cm','555','MC-555',9100,7800,false,0,0,'Batman GG em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 81 x 30 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Batman GG em gesso (81 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',87,36,27,11350),
('animais','Sapo Meditando','sapo-meditando-22x15','22 x 15 cm','163','MC-163',1300,910,false,0,0,'Sapo Meditando em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 22 x 15 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sapo Meditando em gesso (22 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,21,16,900),
('cachorros-gatos','Pinscher G','pinscher-g-32x40','32 x 40 cm','568','MC-568',1950,1560,false,0,0,'Pinscher G em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 32 x 40 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pinscher G em gesso (32 x 40 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,38,28,6450),
('cachorros-gatos','Pinscher','pinscher-24x22','24 x 22 cm','506','MC-506',1300,1040,false,0,0,'Pinscher em gesso, para quem ama cachorros e gatos. Peça média, com 24 x 22 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pinscher em gesso (24 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,28,21,1950),
('animais','Pantera Sentada M','pantera-sentada-m-65x35','65 x 35 cm','606','MC-606',10400,9100,true,0,0,'Pantera Sentada M em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 65 x 35 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pantera Sentada M em gesso (65 x 35 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,41,30,12400),
('cachorros-gatos','Mini Yorkshire','mini-yorkshire-18x14','18 x 14 cm','589','MC-589',1040,780,true,0,0,'Mini Yorkshire em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 18 x 14 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Yorkshire em gesso (18 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,20,16,700),
('cachorros-gatos','Mini Shih Tzu','mini-shih-tzu-18x13','18 x 13 cm','587','MC-587',1040,780,true,0,0,'Mini Shih Tzu em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 18 x 13 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Shih Tzu em gesso (18 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,19,15,600),
('cachorros-gatos','Mini Shar Pei','mini-shar-pei-18x13','18 x 13 cm','590','MC-590',1040,780,true,0,0,'Mini Shar Pei em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 18 x 13 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Shar Pei em gesso (18 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,19,15,600),
('cachorros-gatos','Mini Pug','mini-pug-18x12','18 x 12 cm','585','MC-585',1040,780,true,0,0,'Mini Pug em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 18 x 12 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Pug em gesso (18 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,18,14,550),
('cachorros-gatos','Mini Pastor Alemão','mini-pastor-alemao-20x11','20 x 11 cm','583','MC-583',1040,780,true,0,0,'Mini Pastor Alemão em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 20 x 11 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Pastor Alemão em gesso (20 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,17,14,500),
('cachorros-gatos','Mini Maltes','mini-maltes-15x17','15 x 17 cm','586','MC-586',1040,780,true,0,0,'Mini Maltes em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 15 x 17 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Maltes em gesso (15 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,21,16,750),
('cachorros-gatos','Mini Labrador','mini-labrador-18x13','18 x 13 cm','588','MC-588',1040,780,false,0,0,'Mini Labrador em gesso, para quem ama cachorros e gatos. Peça média, com 18 x 13 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Labrador em gesso (18 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,19,15,600),
('cachorros-gatos','Mini Chihuahua','mini-chihuahua-19x11','19 x 11 cm','584','MC-584',1040,780,false,0,0,'Mini Chihuahua em gesso, para quem ama cachorros e gatos. Peça média, com 19 x 11 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Chihuahua em gesso (19 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,17,14,500),
('cachorros-gatos','Mini Bulldog','mini-bulldog-18x20','18 x 20 cm','591','MC-591',1040,780,false,0,0,'Mini Bulldog em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 18 x 20 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Bulldog em gesso (18 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,24,19,1150),
('animais','Máscara de Leão','mascara-de-leao-47x34','47 x 34 cm','125','MC-125',3900,3250,false,0,0,'Máscara de Leão é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque. Peça grande, com 47 x 34 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Máscara de Leão em gesso (47 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',53,40,9,2050),
('animais','Máscara de Elefante','mascara-de-elefante-38x38','38 x 38 cm','124','MC-124',3900,3250,false,0,0,'Máscara de Elefante é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque. Peça grande, com 38 x 38 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Máscara de Elefante em gesso (38 x 38 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,44,9,1900),
('animais','Leão em pé G','leao-em-pe-g-60x80','60 x 80 cm','602','MC-602',23400,19500,true,0,0,'Leão em pé G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 60 x 80 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Leão em pé G em gesso (60 x 80 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',86,66,48,30000),
('cachorros-gatos','Gato Fofo','gato-fofo-25x16','25 x 16 cm','608','MC-608',1040,780,true,0,0,'Gato Fofo em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 25 x 16 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gato Fofo em gesso (25 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,22,17,1150),
('animais','Elefante Manto G','elefante-manto-g-42x37','42 x 37 cm','397','MC-397',3250,2860,false,0,0,'Elefante Manto G em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 42 x 37 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Manto G em gesso (42 x 37 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,43,32,9000),
('animais','Corujinha Cofre','corujinha-cofre-27x14','27 x 14 cm','385','MC-385',1300,910,false,0,0,'Corujinha Cofre: cofrinho de gesso, decorativo e útil ao mesmo tempo. Peça média, com 27 x 14 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Corujinha Cofre em gesso (27 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,20,16,950),
('animais','Coelho G','coelho-g-60x23','60 x 23 cm','607','MC-607',3900,3250,true,0,0,'Coelho G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 60 x 23 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coelho G em gesso (60 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,29,22,5050),
('animais','Cavalo de Base','cavalo-de-base-40x27','40 x 27 cm','332','MC-332',2340,1950,false,0,0,'Cavalo de Base em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 40 x 27 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cavalo de Base em gesso (40 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,33,25,4650),
('cachorros-gatos','Cachorro Rottweiler G','cachorro-rottweiler-g-60x40','60 x 40 cm','533','MC-533',10400,9100,true,0,0,'Cachorro Rottweiler G em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 60 x 40 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Rottweiler G em gesso (60 x 40 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,46,34,14950),
('cachorros-gatos','Cachorro Pitbull','cachorro-pitbull-65x40','65 x 40 cm','534','MC-534',10400,9100,true,0,0,'Cachorro Pitbull em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 65 x 40 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Pitbull em gesso (65 x 40 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,46,34,16150),
('cachorros-gatos','Cachorro Pastor Alemão G','cachorro-pastor-alemao-g-70x40','70 x 40 cm','532','MC-532',10400,9100,true,0,0,'Cachorro Pastor Alemão G em gesso, para quem ama cachorros e gatos. Peça grande, com 70 x 40 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Pastor Alemão G em gesso (70 x 40 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',76,46,34,17400),
('cachorros-gatos','Cachorro Cocker','cachorro-cocker-25x23','25 x 23 cm','512','MC-512',1300,1040,true,0,0,'Cachorro Cocker em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 25 x 23 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Cocker em gesso (25 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,29,22,2200),
('animais','Boi','boi-31x43','31 x 43 cm','609','MC-609',3250,2860,true,0,0,'Boi em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 31 x 43 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Boi em gesso (31 x 43 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,37,28,6500),
('animais','Águia G','aguia-g-70x45','70 x 45 cm','531','MC-531',10400,9100,true,0,0,'Águia G em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 70 x 45 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Águia G em gesso (70 x 45 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',76,51,38,21950),
('futebol','Quadro Palmeiras','quadro-palmeiras-34x34','34 x 34 cm','246','MC-246',1300,910,false,0,0,'Quadro Palmeiras: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 34 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Palmeiras em gesso (34 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,40,9,1550),
('futebol','Quadro Flamengo','quadro-flamengo-23x20','23 x 20 cm','247','MC-247',1300,910,false,0,0,'Quadro Flamengo é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça média, com 23 x 20 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Flamengo em gesso (23 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,26,9,700),
('umbanda-candomble','Mini Cartola','mini-cartola-03x04','03 x 04 cm','564','MC-564',520,260,false,0,0,'Mini Cartola em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça pequena, com 03 x 04 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Cartola em gesso (03 x 04 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,9,200),
('decoracao','Concha Aberta M','concha-aberta-m-11x32','11 x 32 cm','549','MC-549',3250,2860,false,0,0,'Concha Aberta M em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça grande, com 11 x 32 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Concha Aberta M em gesso (11 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,17,14,750),
('esoterico','Quadro Sol e Lua','quadro-sol-e-lua-21x20','21 x 20 cm','530','MC-530',1560,1300,false,0,0,'Quadro Sol e Lua é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça média, com 21 x 20 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Sol e Lua em gesso (21 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,26,9,650),
('vasos-e-colunas','Vaso 3 Flores','vaso-3-flores-52x25','52 x 25 cm','205','MC-205',4550,3900,false,0,0,'Vaso 3 Flores: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 52 x 25 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso 3 Flores em gesso (52 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',58,31,24,5150),
('vasos-e-colunas','Vaso Fonte Fino','vaso-fonte-fino-57x19','57 x 19 cm','209','MC-209',4550,3900,false,0,0,'Vaso Fonte Fino é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 57 x 19 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Fonte Fino em gesso (57 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',63,25,19,3300),
('catolicos','Cristo Redentor','cristo-redentor-65x48','65 x 48 cm','542','MC-542',3900,3510,false,0,0,'Cristo Redentor em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 65 x 48 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cristo Redentor em gesso (65 x 48 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,54,40,23200),
('catolicos','Anjinho','anjinho-18x07','18 x 07 cm','518','MC-518',1300,1040,false,0,0,'Anjinho em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 18 x 07 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Anjinho em gesso (18 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,13,12,300),
('catolicos','Anjinha','anjinha-18x07','18 x 07 cm','519','MC-519',1300,1040,false,0,0,'Anjinha em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 18 x 07 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Anjinha em gesso (18 x 07 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,13,12,300),
('catolicos','Crucifixo','crucifixo-27x16','27 x 16 cm','068','MC-068',1300,1040,false,0,0,'Crucifixo em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 27 x 16 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Crucifixo em gesso (27 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,22,17,1200),
('catolicos','Quadro Nossa Senhora','quadro-nossa-senhora-37x27','37 x 27 cm','569','MC-569',1560,1300,false,0,0,'Quadro Nossa Senhora: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 37 x 27 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Nossa Senhora em gesso (37 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,33,9,1350),
('umbanda-candomble','Quadro Iemanja','quadro-iemanja-34x16','34 x 16 cm','521','MC-521',1560,1300,false,0,0,'Quadro Iemanja: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Iemanja em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Maria Padilha','maria-padilha-100x40','100 x 40 cm','517','MC-517',39000,39000,false,0,0,'Maria Padilha em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 100 x 40 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Maria Padilha em gesso (100 x 40 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',106,46,34,24800),
('umbanda-candomble','Exu Caveira de Cartola','exu-caveira-de-cartola-28x08','28 x 08 cm','536','MC-536',1560,1300,false,0,0,'Imagem de Exu Caveira de Cartola em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 28 x 08 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Caveira de Cartola em gesso (28 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,14,12,450),
('umbanda-candomble','Erê menino','ere-menino-11x09','11 x 09 cm','529','MC-529',1300,1040,false,0,0,'Erê menino em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça pequena, com 11 x 09 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Erê menino em gesso (11 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,15,12,300),
('umbanda-candomble','Erê menina','ere-menina-11x09','11 x 09 cm','528','MC-528',1300,1040,false,0,0,'Erê menina em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça pequena, com 11 x 09 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Erê menina em gesso (11 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,15,12,300),
('esoterico','Deusa Triplice','deusa-triplice-28x19','28 x 19 cm','043','MC-043',2080,1820,false,0,0,'Deusa Triplice em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça média, com 28 x 19 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deusa Triplice em gesso (28 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,25,19,1700),
('umbanda-candomble','Quadro Zé Pilintra','quadro-ze-pilintra-34x16','34 x 16 cm','524','MC-524',1560,1300,false,0,0,'Quadro Zé Pilintra: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Zé Pilintra em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Quadro Xango','quadro-xango-33x16','33 x 16 cm','523','MC-523',1560,1300,false,0,0,'Quadro Xango: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 33 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Xango em gesso (33 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,22,9,800),
('umbanda-candomble','Quadro Oxum','quadro-oxum-34x17','34 x 17 cm','570','MC-570',1560,1300,false,0,0,'Quadro Oxum: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 17 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Oxum em gesso (34 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,23,9,850),
('umbanda-candomble','Quadro Oxala','quadro-oxala-34x17','34 x 17 cm','571','MC-571',1560,1300,false,0,0,'Quadro Oxala é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 34 x 17 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Oxala em gesso (34 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,23,9,850),
('etnias','Namorador M','namorador-m-35x26','35 x 26 cm','141','MC-141',2600,2340,false,0,0,'Namorador M em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 35 x 26 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namorador M em gesso (35 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,32,24,3800),
('etnias','Namoradeira Mão no Rosto M','namoradeira-mao-no-rosto-m-40x30','40 x 30 cm','138','MC-138',2600,2340,false,0,0,'Namoradeira Mão no Rosto M em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 40 x 30 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira Mão no Rosto M em gesso (40 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,36,27,5700),
('etnias','Namoradeira duas Mãos M','namoradeira-duas-maos-m-36x27','36 x 27 cm','142','MC-142',2600,2340,false,0,0,'Namoradeira duas Mãos M em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 36 x 27 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira duas Mãos M em gesso (36 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,33,25,4200),
('etnias','Namoradeira com Rosa G','namoradeira-com-rosa-g-50x34','50 x 34 cm','140','MC-140',3250,2990,false,0,0,'Namoradeira com Rosa G em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 50 x 34 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira com Rosa G em gesso (50 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,40,30,9050),
('esoterico','Incensário Detalhado','incensario-detalhado-22x4','22 x 4 cm','181','MC-181',650,390,false,0,0,'Incensário Detalhado é um incensário em gesso que deixa o canto de meditação ou o altar mais bonito. Peça média, com 22 x 4 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Incensário Detalhado em gesso (22 x 4 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,12,10,250),
('esoterico','Insensário Liso','insensario-liso-25x3','25 x 3 cm','489','MC-489',650,390,false,0,0,'Insensário Liso: incensário de gesso para apoiar o incenso com segurança e estilo. Peça média, com 25 x 3 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Insensário Liso em gesso (25 x 3 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,12,9,250),
('esoterico','Insensário Lua','insensario-lua-25x3','25 x 3 cm','487','MC-487',650,390,false,0,0,'Insensário Lua é um incensário em gesso que deixa o canto de meditação ou o altar mais bonito. Peça média, com 25 x 3 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Insensário Lua em gesso (25 x 3 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,12,9,250),
('esoterico','Incensário de Estrela','incensario-de-estrela-22x4','22 x 4 cm','488','MC-488',650,390,false,0,0,'Incensário de Estrela é um incensário em gesso que deixa o canto de meditação ou o altar mais bonito. Peça média, com 22 x 4 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Incensário de Estrela em gesso (22 x 4 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,12,10,250),
('etnias','Barraqueiras (Direita)','barraqueiras-direita-39x20','39 x 20 cm','545','MC-545',1950,1560,false,0,0,'Barraqueiras (Direita) em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 39 x 20 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Barraqueiras (Direita) em gesso (39 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,26,20,2550),
('etnias','Barraqueiras (Esquerda)','barraqueiras-esquerda-39x20','39 x 20 cm','544','MC-544',1950,1560,false,0,0,'Barraqueiras (Esquerda) em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 39 x 20 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Barraqueiras (Esquerda) em gesso (39 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,26,20,2550),
('decoracao','Mini Busto Maria Antonieta','mini-busto-maria-antonieta-14x08','14 x 08 cm','565','MC-565',910,650,false,0,0,'Mini Busto Maria Antonieta: busto em gesso com acabamento escultórico, peça de destaque para estante, mesa ou ateliê. Peça pequena, com 14 x 08 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Busto Maria Antonieta em gesso (14 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,14,12,300),
('etnias','Mascara de Circulos G','mascara-de-circulos-g-95x17','95 x 17 cm','114','MC-114',3900,3250,false,0,0,'Mascara de Circulos G: máscara decorativa de gesso para parede, com traços marcantes. Peça grande, com 95 x 17 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara de Circulos G em gesso (95 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',101,23,9,2100),
('umbanda-candomble','Alguidar de Gesso','alguidar-de-gesso-17x25','17 x 25 cm','082','MC-082',1040,780,false,0,0,'Alguidar de Gesso em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 17 x 25 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Alguidar de Gesso em gesso (17 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,23,18,1250),
('etnias','Namoradeira de Piton M','namoradeira-de-piton-m-40x30','40 x 30 cm','137','MC-137',2600,2340,false,0,0,'Namoradeira de Piton M em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 40 x 30 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira de Piton M em gesso (40 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,36,27,5700),
('etnias','Namoradeira De Lado M','namoradeira-de-lado-m-40x29','40 x 29 cm','136','MC-136',2600,2340,false,0,0,'Namoradeira De Lado M em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 40 x 29 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira De Lado M em gesso (40 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,35,26,5350),
('etnias','Namoradeira de Laço M','namoradeira-de-laco-m-43x27','43 x 27 cm','135','MC-135',2600,2340,false,0,0,'Namoradeira de Laço M em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 43 x 27 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira de Laço M em gesso (43 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,33,25,4950),
('budas-oriental','Namoradeira Japonesa M','namoradeira-japonesa-m-38x29','38 x 29 cm','134','MC-134',2600,2340,false,0,0,'Namoradeira Japonesa M em gesso, para trazer calma e equilíbrio à decoração. Peça grande, com 38 x 29 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira Japonesa M em gesso (38 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,35,26,5050),
('etnias','Namoradeira de Trança M','namoradeira-de-tranca-m-36x30','36 x 30 cm','133','MC-133',2600,2340,false,0,0,'Namoradeira de Trança M em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 36 x 30 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira de Trança M em gesso (36 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,36,27,5150),
('etnias','Namoradeira de Piton P','namoradeira-de-piton-p-33x20','33 x 20 cm','130','MC-130',1560,1300,false,0,0,'Namoradeira de Piton P em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 33 x 20 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira de Piton P em gesso (33 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,26,20,2200),
('etnias','Namoradeira de Trança P','namoradeira-de-tranca-p-29x20','29 x 20 cm','143','MC-143',1560,1300,false,0,0,'Namoradeira de Trança P em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça média, com 29 x 20 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira de Trança P em gesso (29 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,26,20,1950),
('etnias','Namoradeira de Coque PP','namoradeira-de-coque-pp-19x13','19 x 13 cm','132','MC-132',1040,780,false,0,0,'Namoradeira de Coque PP em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça média, com 19 x 13 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira de Coque PP em gesso (19 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,19,15,650),
('etnias','Namoradeira de Piton PP','namoradeira-de-piton-pp-18x14','18 x 14 cm','129','MC-129',1040,780,false,0,0,'Namoradeira de Piton PP em gesso, peça de decoração com traços culturais marcantes. Peça média, com 18 x 14 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira de Piton PP em gesso (18 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,20,16,700),
('etnias','Namoradeita na Janela de Trança','namoradeita-na-janela-de-tranca-47x54','47 x 54 cm','128','MC-128',4550,4160,false,0,0,'Namoradeita na Janela de Trança em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 47 x 54 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeita na Janela de Trança em gesso (47 x 54 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',60,53,39,18500),
('etnias','Namoradeira na Janela de Laço','namoradeira-na-janela-de-laco-42x53','42 x 53 cm','127','MC-127',4550,4160,false,0,0,'Namoradeira na Janela de Laço em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 42 x 53 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Namoradeira na Janela de Laço em gesso (42 x 53 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',59,48,35,14550),
('budas-oriental','Rama','rama-88x18','88 x 18 cm','546','MC-546',2210,1950,false,0,0,'Rama em gesso, para trazer calma e equilíbrio à decoração. Peça grande, com 88 x 18 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Rama em gesso (88 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',94,24,19,4550),
('budas-oriental','Sita','sita-88x18','88 x 18 cm','547','MC-547',2210,1950,false,0,0,'Sita em gesso: peça de inspiração oriental que combina com cantos de meditação, salas e escritórios. Peça grande, com 88 x 18 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sita em gesso (88 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',94,24,19,4550),
('umbanda-candomble','Quadro Pomba Gira','quadro-pomba-gira-34x16','34 x 16 cm','596','MC-596',1560,1300,true,0,0,'Quadro Pomba Gira é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Pomba Gira em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Quadro Omolu','quadro-omolu-34x16','34 x 16 cm','597','MC-597',1560,1300,true,0,0,'Quadro Omolu: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Omolu em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Quadro Preta Velha','quadro-preta-velha-34x16','34 x 16 cm','594','MC-594',1560,1300,true,0,0,'Quadro Preta Velha: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Preta Velha em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Quadro Preto Velho','quadro-preto-velho-34x16','34 x 16 cm','593','MC-593',1560,1300,true,0,0,'Quadro Preto Velho: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Preto Velho em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Quadro Cigana','quadro-cigana-34x16','34 x 16 cm','595','MC-595',1560,1300,true,0,0,'Quadro Cigana é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Cigana em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Quadro Iansã','quadro-iansa-34x16','34 x 16 cm','592','MC-592',1560,1300,true,0,0,'Quadro Iansã: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Iansã em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Quadro Ogum','quadro-ogum-34x16','34 x 16 cm','598','MC-598',1560,1300,true,0,0,'Quadro Ogum: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 34 x 16 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Ogum em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,9,800),
('umbanda-candomble','Iemanja Braços Abertos','iemanja-bracos-abertos-32x19','32 x 19 cm','572','MC-572',2080,1820,true,8990,6290,'Iemanja Braços Abertos em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 32 x 19 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanja Braços Abertos em gesso (32 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,25,19,1900),
('personagens','Hulk GG','hulk-gg-56x46','56 x 46 cm','579','MC-579',9100,7800,true,0,0,'Hulk GG em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 56 x 46 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Hulk GG em gesso (56 x 46 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',62,52,38,18400),
('decoracao','Concha Fechada M','concha-fechada-m-28x37','28 x 37 cm','578','MC-578',7150,6500,true,0,0,'Concha Fechada M em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 28 x 37 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Concha Fechada M em gesso (28 x 37 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,34,26,4600),
('cachorros-gatos','Cachorro Poodle','cachorro-poodle-35x32','35 x 32 cm','574','MC-574',1950,1560,true,0,0,'Cachorro Poodle em gesso, para quem ama cachorros e gatos. Peça grande, com 35 x 32 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Poodle em gesso (35 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,38,28,5650),
('cachorros-gatos','Cachorro Buldog M','cachorro-buldog-m-32x48','32 x 48 cm','575','MC-575',2600,2340,false,0,0,'Cachorro Buldog M em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 32 x 48 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Buldog M em gesso (32 x 48 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,38,28,7700),
('esoterico','Busto Caveira','busto-caveira-35x26','35 x 26 cm','573','MC-573',3900,3250,true,0,0,'Busto Caveira: busto em gesso com acabamento escultórico, peça de destaque para estante, mesa ou ateliê. Peça grande, com 35 x 26 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto Caveira em gesso (35 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,32,24,3800),
('personagens','Batman M','batman-m-54x24','54 x 24 cm','577','MC-577',3250,2860,true,0,0,'Batman M em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 54 x 24 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Batman M em gesso (54 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',60,30,23,4950),
('personagens','Vegeta','vegeta-85x26','85 x 26 cm','582','MC-582',9100,7800,true,0,0,'Vegeta em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 85 x 26 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vegeta em gesso (85 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',91,32,24,9000),
('cachorros-gatos','Shih tzu Pelo Longo','shih-tzu-pelo-longo-29x38','29 x 38 cm','576','MC-576',1560,1300,true,0,0,'Shih tzu Pelo Longo em gesso, para quem ama cachorros e gatos. Peça grande, com 29 x 38 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Shih tzu Pelo Longo em gesso (29 x 38 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,35,26,5050),
('vasos-e-colunas','Coluna das Flores','coluna-das-flores-58x23','58 x 23 cm','233','MC-233',4550,3900,false,0,0,'Coluna das Flores é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 58 x 23 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna das Flores em gesso (58 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',64,29,22,4850),
('vasos-e-colunas','Coluna Canelada PP','coluna-canelada-pp-31x17','31 x 17 cm','232','MC-232',1950,1560,false,0,0,'Coluna Canelada PP é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 31 x 17 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Canelada PP em gesso (31 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,23,18,1500),
('vasos-e-colunas','Coluna Anjo PP','coluna-anjo-pp-31x17','31 x 17 cm','231','MC-231',1950,1560,false,0,0,'Coluna Anjo PP é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 31 x 17 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Anjo PP em gesso (31 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,23,18,1500),
('vasos-e-colunas','Coluna Trabalhada P','coluna-trabalhada-p-45x23','45 x 23 cm','230','MC-230',3900,3250,false,0,0,'Coluna Trabalhada P é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 45 x 23 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Trabalhada P em gesso (45 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,29,22,3800),
('vasos-e-colunas','Coluna Trabalhada Detalhada','coluna-trabalhada-detalhada-45x23','45 x 23 cm','229','MC-229',3900,3250,false,0,0,'Coluna Trabalhada Detalhada é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 45 x 23 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Trabalhada Detalhada em gesso (45 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,29,22,3800),
('vasos-e-colunas','Coluna Marajoara Hexagonal','coluna-marajoara-hexagonal-57x20','57 x 20 cm','228','MC-228',4550,3900,false,0,0,'Coluna Marajoara Hexagonal é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 57 x 20 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Marajoara Hexagonal em gesso (57 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',63,26,20,3650),
('vasos-e-colunas','Coluna Marajoara G','coluna-marajoara-g-75x22','75 x 22 cm','226','MC-226',5200,4550,false,0,0,'Coluna Marajoara G: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico. Peça grande, com 75 x 22 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Marajoara G em gesso (75 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',81,28,21,5750),
('vasos-e-colunas','Coluna Marajoara M','coluna-marajoara-m-60x22','60 x 22 cm','225','MC-225',4550,3900,false,0,0,'Coluna Marajoara M é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 60 x 22 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Marajoara M em gesso (60 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,28,21,4600),
('vasos-e-colunas','Coluna Canelada G','coluna-canelada-g-100x26','100 x 26 cm','224','MC-224',7150,6500,false,0,0,'Coluna Canelada G é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 100 x 26 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Canelada G em gesso (100 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',106,32,24,10550),
('vasos-e-colunas','Coluna Canelada Detalhada','coluna-canelada-detalhada-60x29','60 x 29 cm','223','MC-223',5200,4550,false,0,0,'Coluna Canelada Detalhada: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico. Peça grande, com 60 x 29 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Canelada Detalhada em gesso (60 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,35,26,7900),
('vasos-e-colunas','Coluna Canelada Básica P','coluna-canelada-basica-p-46x25','46 x 25 cm','222','MC-222',3900,3250,false,0,0,'Coluna Canelada Básica P: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico. Peça grande, com 46 x 25 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Canelada Básica P em gesso (46 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',52,31,24,4550),
('vasos-e-colunas','Coluna Canelada Básica M','coluna-canelada-basica-m-60x25','60 x 25 cm','221','MC-221',4550,3900,false,0,0,'Coluna Canelada Básica M é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo. Peça grande, com 60 x 25 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Canelada Básica M em gesso (60 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,31,24,5900),
('vasos-e-colunas','Coluna Canelada P','coluna-canelada-p-45x24','45 x 24 cm','220','MC-220',3900,3250,false,0,0,'Coluna Canelada P: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico. Peça grande, com 45 x 24 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coluna Canelada P em gesso (45 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,30,23,4150),
('vasos-e-colunas','Vaso do Cálice P','vaso-do-calice-p-34x16','34 x 16 cm','213','MC-213',1950,1560,false,0,0,'Vaso do Cálice P: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 34 x 16 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso do Cálice P em gesso (34 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,22,17,1500),
('vasos-e-colunas','Vaso Italiano','vaso-italiano-25x12','25 x 12 cm','235','MC-235',1950,1560,false,0,0,'Vaso Italiano: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça média, com 25 x 12 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Italiano em gesso (25 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,18,14,700),
('vasos-e-colunas','Centro de Mesa G','centro-de-mesa-g-48x21','48 x 21 cm','234','MC-234',3250,2860,false,0,0,'Centro de Mesa G é uma peça em gesso para mesa e aparador, bonita sozinha ou com frutas e enfeites. Peça grande, com 48 x 21 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Centro de Mesa G em gesso (48 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,27,21,3400),
('vasos-e-colunas','Vasinho Suculenta','vasinho-suculenta-05x05','05 x 05 cm','197','MC-197',390,260,false,0,0,'Vasinho Suculenta: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça pequena, com 05 x 05 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho Suculenta em gesso (05 x 05 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,11,200),
('vasos-e-colunas','Vasinho Quadrado','vasinho-quadrado-4x5','4 x 5 cm','212','MC-212',390,260,false,0,0,'Vasinho Quadrado é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça pequena, com 4 x 5 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho Quadrado em gesso (4 x 5 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,10,200),
('vasos-e-colunas','Vasinho Redondo','vasinho-redondo-4x5','4 x 5 cm','211','MC-211',390,260,false,0,0,'Vasinho Redondo: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça pequena, com 4 x 5 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho Redondo em gesso (4 x 5 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,10,200),
('vasos-e-colunas','Vasinho Coração','vasinho-coracao-4x5','4 x 5 cm','210','MC-210',390,260,false,0,0,'Vasinho Coração: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça pequena, com 4 x 5 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho Coração em gesso (4 x 5 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,10,200),
('vasos-e-colunas','Kit 3 Bules','kit-3-bules-27x45','27 x 45 cm','193','MC-193',3250,2600,false,0,0,'Kit 3 Bules reúne peças em gesso pensadas para serem usadas juntas. Peça grande, com 27 x 45 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kit 3 Bules em gesso (27 x 45 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,33,25,5200),
('vasos-e-colunas','Vaso do Laço','vaso-do-laco-11x10','11 x 10 cm','192','MC-192',1300,1040,false,0,0,'Vaso do Laço é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça pequena, com 11 x 10 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso do Laço em gesso (11 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,16,13,300),
('vasos-e-colunas','Vaso Marajoara P','vaso-marajoara-p-30x15','30 x 15 cm','189','MC-189',1950,1560,false,0,0,'Vaso Marajoara P: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça média, com 30 x 15 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Marajoara P em gesso (30 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,21,16,1200),
('vasos-e-colunas','Vaso Arara','vaso-arara-26x14','26 x 14 cm','191','MC-191',1950,1560,false,0,0,'Vaso Arara é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça média, com 26 x 14 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Arara em gesso (26 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,20,16,950),
('vasos-e-colunas','Vaso Quadrado Quatro Rosas','vaso-quadrado-quatro-rosas-59x18','59 x 18 cm','217','MC-217',4550,3900,false,0,0,'Vaso Quadrado Quatro Rosas é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 59 x 18 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Quadrado Quatro Rosas em gesso (59 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',65,24,19,3100),
('vasos-e-colunas','Vaso Quadrado de Rosa','vaso-quadrado-de-rosa-59x18','59 x 18 cm','216','MC-216',4550,3900,false,0,0,'Vaso Quadrado de Rosa: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 59 x 18 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Quadrado de Rosa em gesso (59 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',65,24,19,3100),
('vasos-e-colunas','Vaso Quadrado Rosa G','vaso-quadrado-rosa-g-59x22','59 x 22 cm','219','MC-219',4550,3900,false,0,0,'Vaso Quadrado Rosa G é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 59 x 22 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Quadrado Rosa G em gesso (59 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',65,28,21,4550),
('vasos-e-colunas','Vaso Lilo','vaso-lilo-56x21','56 x 21 cm','196','MC-196',4550,3900,false,0,0,'Vaso Lilo é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 56 x 21 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Lilo em gesso (56 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',62,27,21,3950),
('vasos-e-colunas','Vaso 3 Rosas','vaso-3-rosas-52x25','52 x 25 cm','204','MC-204',4550,3900,false,0,0,'Vaso 3 Rosas: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 52 x 25 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso 3 Rosas em gesso (52 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',58,31,24,5150),
('vasos-e-colunas','Vaso Marajoara G','vaso-marajoara-g-58x29','58 x 29 cm','215','MC-215',4550,3900,false,0,0,'Vaso Marajoara G: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 58 x 29 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Marajoara G em gesso (58 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',64,35,26,7650),
('vasos-e-colunas','Vasinho','vasinho-19x12','19 x 12 cm','214','MC-214',1560,1300,false,0,0,'Vasinho é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça média, com 19 x 12 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vasinho em gesso (19 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,18,14,550),
('vasos-e-colunas','Vaso do Lilo','vaso-do-lilo-57x23','57 x 23 cm','203','MC-203',4550,3900,false,0,0,'Vaso do Lilo: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 57 x 23 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso do Lilo em gesso (57 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',63,29,22,4800),
('vasos-e-colunas','Vaso Boca Larga','vaso-boca-larga-42x34','42 x 34 cm','202','MC-202',4550,3900,false,0,0,'Vaso Boca Larga é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 42 x 34 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Boca Larga em gesso (42 x 34 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,40,30,7600),
('vasos-e-colunas','Vaso da Corda','vaso-da-corda-44x25','44 x 25 cm','201','MC-201',4550,3900,false,0,0,'Vaso da Corda é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 44 x 25 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso da Corda em gesso (44 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,31,24,4400),
('vasos-e-colunas','Vaso de Girassol','vaso-de-girassol-59x25','59 x 25 cm','200','MC-200',4550,3900,false,0,0,'Vaso de Girassol é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 59 x 25 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso de Girassol em gesso (59 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',65,31,24,5800),
('vasos-e-colunas','Vaso Da Rosa Fino','vaso-da-rosa-fino-56x23','56 x 23 cm','199','MC-199',4550,3900,false,0,0,'Vaso Da Rosa Fino é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 56 x 23 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Da Rosa Fino em gesso (56 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',62,29,22,4700),
('vasos-e-colunas','Vaso Da Rosa G','vaso-da-rosa-g-58x33','58 x 33 cm','198','MC-198',4550,3900,false,0,0,'Vaso Da Rosa G: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 58 x 33 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Da Rosa G em gesso (58 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',64,39,29,9850),
('vasos-e-colunas','Vaso Marajoara M','vaso-marajoara-m-37x26','37 x 26 cm','195','MC-195',4550,3900,false,0,0,'Vaso Marajoara M: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 37 x 26 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Marajoara M em gesso (37 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,32,24,4000),
('vasos-e-colunas','Vaso Copo de Leite','vaso-copo-de-leite-59x28','59 x 28 cm','194','MC-194',4550,3900,false,0,0,'Vaso Copo de Leite é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 59 x 28 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Copo de Leite em gesso (59 x 28 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',65,34,26,7250),
('vasos-e-colunas','Vaso Amassado','vaso-amassado-55x29','55 x 29 cm','188','MC-188',3250,2990,false,0,0,'Vaso Amassado é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 55 x 29 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Amassado em gesso (55 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',61,35,26,7250),
('vasos-e-colunas','Kit Trio de Vasos','kit-trio-de-vasos-44x52x60','44 x 52 x 60 cm','187','MC-187',5850,5200,false,0,0,'Kit Trio de Vasos: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 44 x 52 x 60 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kit Trio de Vasos em gesso (44 x 52 x 60 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,58,50,30000),
('vasos-e-colunas','Vaso de Camponesa','vaso-de-camponesa-55x23','55 x 23 cm','186','MC-186',4550,3900,false,0,0,'Vaso de Camponesa é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 55 x 23 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso de Camponesa em gesso (55 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',61,29,22,4650),
('vasos-e-colunas','Vaso Abóbora','vaso-abobora-37x19','37 x 19 cm','185','MC-185',1950,1560,false,0,0,'Vaso Abóbora: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 37 x 19 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaso Abóbora em gesso (37 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,25,19,2200),
('vasos-e-colunas','Castiçal com Bonecos','castical-com-bonecos-20x10','20 x 10 cm','472','MC-472',1560,1300,false,0,0,'Castiçal com Bonecos: castiçal de gesso para velas, ótimo em mesas, altares e decoração de eventos. Peça média, com 20 x 10 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Castiçal com Bonecos em gesso (20 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,16,13,450),
('vasos-e-colunas','Castiçal de Coluna','castical-de-coluna-22x7','22 x 7 cm','471','MC-471',1560,1300,false,0,0,'Castiçal de Coluna é um castiçal em gesso que dá um ar clássico à mesa e ao altar. Peça média, com 22 x 7 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Castiçal de Coluna em gesso (22 x 7 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,13,12,350),
('vasos-e-colunas','Castiçal Detalhado','castical-detalhado-20x10','20 x 10 cm','470','MC-470',1560,1300,false,0,0,'Castiçal Detalhado: castiçal de gesso para velas, ótimo em mesas, altares e decoração de eventos. Peça média, com 20 x 10 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Castiçal Detalhado em gesso (20 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,16,13,450),
('catolicos','Cruz com Passáro','cruz-com-passaro-34x24','34 x 24 cm','493','MC-493',1560,1300,false,0,0,'Cruz com Passáro em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 34 x 24 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cruz com Passáro em gesso (34 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,30,23,3150),
('catolicos','Cruz 03','cruz-03-24x15','24 x 15 cm','492','MC-492',1300,1040,false,0,0,'Imagem de Cruz 03 em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 24 x 15 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cruz 03 em gesso (24 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,21,16,1000),
('catolicos','Cruz 02','cruz-02-25x15','25 x 15 cm','491','MC-491',1300,1040,false,0,0,'Cruz 02 em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 25 x 15 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cruz 02 em gesso (25 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,21,16,1000),
('catolicos','Cruz 01','cruz-01-24x14','24 x 14 cm','490','MC-490',1300,1040,false,0,0,'Imagem de Cruz 01 em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 24 x 14 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cruz 01 em gesso (24 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,20,16,850),
('vasos-e-colunas','Peanha','peanha-18x16','18 x 16 cm','071','MC-071',1300,1040,false,0,0,'Peanha: peanha de gesso, o suporte de parede para apoiar imagens de santos e orixás. Peça média, com 18 x 16 cm (altura x largura). Deixa a imagem em destaque e protegida, no alto da parede.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Peanha em gesso (18 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,22,17,850),
('catolicos','José,Maria e Jesus','jose-maria-e-jesus-24x16','24 x 16 cm','066','MC-066',1560,1300,false,0,0,'José,Maria e Jesus em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 24 x 16 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','José,Maria e Jesus em gesso (24 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,22,17,1100),
('catolicos','Quadro da Santa Ceia','quadro-da-santa-ceia-36x67','36 x 67 cm','070','MC-070',4550,3900,false,0,0,'Quadro da Santa Ceia é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 36 x 67 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro da Santa Ceia em gesso (36 x 67 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',73,42,9,3050),
('catolicos','Sagrada Família (rústico)','sagrada-familia-rustico-32x26','32 x 26 cm','032','MC-032',2860,2600,false,0,0,'Sagrada Família (rústico) em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 32 x 26 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sagrada Família (rústico) em gesso (32 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,32,24,3500),
('catolicos','Sagrada Familia Junta','sagrada-familia-junta-29x15','29 x 15 cm','479','MC-479',1560,1300,false,0,0,'Sagrada Familia Junta em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 29 x 15 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sagrada Familia Junta em gesso (29 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,21,16,1150),
('natal-datas','Presépio de Encaixe','presepio-de-encaixe-20x15','20 x 15 cm','498','MC-498',3250,2600,false,0,0,'Presépio de Encaixe é um presépio em gesso, tradicional e cheio de significado para o Natal. Peça média, com 20 x 15 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Presépio de Encaixe em gesso (20 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,21,16,850),
('natal-datas','Presépio Rustico','presepio-rustico-33x65','33 x 65 cm','065','MC-065',11700,10400,false,0,0,'Presépio Rustico: presépio em gesso para montar o Natal em família. Peça grande, com 33 x 65 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Presépio Rustico em gesso (33 x 65 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,39,29,11050),
('catolicos','Divino Pai Eterno','divino-pai-eterno-19x12','19 x 12 cm','067','MC-067',1300,1040,false,0,0,'Divino Pai Eterno em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 19 x 12 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Divino Pai Eterno em gesso (19 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,18,14,550),
('catolicos','Anjo Florença','anjo-florenca-23x08','23 x 08 cm','064','MC-064',910,650,false,0,0,'Imagem de Anjo Florença em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 23 x 08 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Anjo Florença em gesso (23 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,14,12,400),
('catolicos','Anjo com Flores','anjo-com-flores-49x26','49 x 26 cm','063','MC-063',3900,3250,false,0,0,'Anjo com Flores em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 49 x 26 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Anjo com Flores em gesso (49 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',55,32,24,5250),
('catolicos','Anjo no Poste','anjo-no-poste-68x30','68 x 30 cm','062','MC-062',4550,4160,false,0,0,'Imagem de Anjo no Poste em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 68 x 30 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Anjo no Poste em gesso (68 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',74,36,27,9550),
('catolicos','São Francisco de Assis','sao-francisco-de-assis-22x13','22 x 13 cm','073','MC-073',1560,1300,false,6490,4540,'Imagem de São Francisco de Assis em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 22 x 13 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São Francisco de Assis em gesso (22 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,19,15,700),
('catolicos','Ns. Aparecida Dois Terços G','ns-aparecida-dois-tercos-g-64x26','64 x 26 cm','044','MC-044',3900,3250,false,0,0,'Imagem de Ns. Aparecida Dois Terços G em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 64 x 26 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. Aparecida Dois Terços G em gesso (64 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',70,32,24,6800),
('catolicos','Jesus Cristo','jesus-cristo-57x42','57 x 42 cm','061','MC-061',3900,3250,false,0,0,'Imagem de Jesus Cristo em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 57 x 42 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Jesus Cristo em gesso (57 x 42 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',63,48,35,15650),
('catolicos','Ns. Das Graças','ns-das-gracas-63x23','63 x 23 cm','060','MC-060',3900,3250,false,0,0,'Imagem de Ns. Das Graças em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 63 x 23 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. Das Graças em gesso (63 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',69,29,22,5300),
('catolicos','Sagrado Coração de Jesus','sagrado-coracao-de-jesus-65x19','65 x 19 cm','049','MC-049',3900,3250,false,0,0,'Sagrado Coração de Jesus em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 65 x 19 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sagrado Coração de Jesus em gesso (65 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,25,19,3750),
('catolicos','Sagrado Coração de Maria','sagrado-coracao-de-maria-65x19','65 x 19 cm','050','MC-050',3900,3250,false,0,0,'Sagrado Coração de Maria em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 65 x 19 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sagrado Coração de Maria em gesso (65 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,25,19,3750),
('catolicos','Santa Rita de Cássia','santa-rita-de-cassia-37x12','37 x 12 cm','055','MC-055',1560,1300,false,0,0,'Santa Rita de Cássia em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 37 x 12 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Santa Rita de Cássia em gesso (37 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,18,14,950),
('catolicos','Nhá Chica','nha-chica-15x9','15 x 9 cm','053','MC-053',1300,1040,false,0,0,'Imagem de Nhá Chica em gesso, com feições delicadas e detalhes bem marcados. Peça pequena, com 15 x 9 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Nhá Chica em gesso (15 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,15,12,350),
('catolicos','Santo Antônio Baby','santo-antonio-baby-15x06','15 x 06 cm','069','MC-069',910,650,false,0,0,'Imagem de Santo Antônio Baby em gesso, com feições delicadas e detalhes bem marcados. Peça pequena, com 15 x 06 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Santo Antônio Baby em gesso (15 x 06 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,12,12,250),
('catolicos','Santo Expedito','santo-expedito-28x9','28 x 9 cm','481','MC-481',1560,1300,false,0,0,'Imagem de Santo Expedito em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 28 x 9 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Santo Expedito em gesso (28 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,15,12,500),
('catolicos','Ns. Grávida','ns-gravida-30x10','30 x 10 cm','038','MC-038',1300,1040,false,0,0,'Ns. Grávida em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 30 x 10 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. Grávida em gesso (30 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,16,13,600),
('catolicos','N.S Aparecida','n-s-aparecida-33x16','33 x 16 cm','040','MC-040',1560,1300,false,0,0,'Imagem de N.S Aparecida em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 33 x 16 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','N.S Aparecida em gesso (33 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,22,17,1450),
('catolicos','Ns. Senhora das Graça','ns-senhora-das-graca-25x10','25 x 10 cm','034','MC-034',1560,1300,false,0,0,'Ns. Senhora das Graça em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 25 x 10 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. Senhora das Graça em gesso (25 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,16,13,550),
('catolicos','Ns. da Aparecida','ns-da-aparecida-24x15','24 x 15 cm','033','MC-033',1560,1300,false,0,0,'Ns. da Aparecida em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 24 x 15 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ns. da Aparecida em gesso (24 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,21,16,1000),
('catolicos','Quadro Ns. Aparecida','quadro-ns-aparecida-21x21','21 x 21 cm','037','MC-037',1300,1040,false,0,0,'Quadro Ns. Aparecida: quadro em relevo de gesso, feito para ir direto na parede. Peça média, com 21 x 21 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Ns. Aparecida em gesso (21 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,27,9,650),
('catolicos','Quadro São Jorge','quadro-sao-jorge-32x31','32 x 31 cm','027','MC-027',2210,1950,false,0,0,'Quadro São Jorge é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 32 x 31 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro São Jorge em gesso (32 x 31 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,37,9,1350),
('catolicos','São Jorge P','sao-jorge-p-26x18','26 x 18 cm','059','MC-059',1560,1300,false,6490,4540,'São Jorge P em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça média, com 26 x 18 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São Jorge P em gesso (26 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,24,19,1450),
('catolicos','Mandala de São Miguel Arcanjo','mandala-de-sao-miguel-arcanjo-33x33','33 x 33 cm','495','MC-495',2210,1950,false,0,0,'Mandala de São Miguel Arcanjo é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 33 x 33 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala de São Miguel Arcanjo em gesso (33 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,39,9,1450),
('catolicos','São Miguel Arcanjo','sao-miguel-arcanjo-23x15','23 x 15 cm','035','MC-035',1300,1040,false,0,0,'Imagem de São Miguel Arcanjo em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 23 x 15 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','São Miguel Arcanjo em gesso (23 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,21,16,950),
('umbanda-candomble','Cigana do Pandero','cigana-do-pandero-46x15','46 x 15 cm','031','MC-031',2080,1820,false,0,0,'Cigana do Pandero em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 46 x 15 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigana do Pandero em gesso (46 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',52,21,16,1750),
('umbanda-candomble','Orixá Xango','orixa-xango-30x16','30 x 16 cm','021','MC-021',1560,1300,false,0,0,'Orixá Xango em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 30 x 16 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Orixá Xango em gesso (30 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,22,17,1350),
('umbanda-candomble','Obaluae','obaluae-32x12','32 x 12 cm','005','MC-005',1560,1300,false,0,0,'Obaluae em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 32 x 12 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Obaluae em gesso (32 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,18,14,850),
('umbanda-candomble','Iemanja da Estrela','iemanja-da-estrela-33x16','33 x 16 cm','022','MC-022',1560,1300,false,0,0,'Imagem de Iemanja da Estrela em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 33 x 16 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanja da Estrela em gesso (33 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,22,17,1450),
('umbanda-candomble','Iemanja G','iemanja-g-43x24','43 x 24 cm','030','MC-030',2340,1950,false,0,0,'Imagem de Iemanja G em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 43 x 24 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanja G em gesso (43 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,30,23,3950),
('umbanda-candomble','Iemanja M','iemanja-m-35x15','35 x 15 cm','026','MC-026',1950,1560,false,0,0,'Imagem de Iemanja M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 35 x 15 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iemanja M em gesso (35 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,21,16,1350),
('umbanda-candomble','Pombagira M','pombagira-m-38x20','38 x 20 cm','025','MC-025',2080,1820,false,9990,6990,'Imagem de Pombagira M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 38 x 20 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pombagira M em gesso (38 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,26,20,2500),
('umbanda-candomble','Pombagira P','pombagira-p-25x14','25 x 14 cm','028','MC-028',1560,1300,false,6490,4540,'Imagem de Pombagira P em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 25 x 14 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pombagira P em gesso (25 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,20,16,900),
('umbanda-candomble','Exu','exu-23x8','23 x 8 cm','500','MC-500',1300,1040,false,0,0,'Imagem de Exu em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 23 x 8 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu em gesso (23 x 8 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,14,12,400),
('umbanda-candomble','Oxumarê','oxumare-23x09','23 x 09 cm','012','MC-012',1300,1040,false,0,0,'Imagem de Oxumarê em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 23 x 09 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxumarê em gesso (23 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,15,12,450),
('umbanda-candomble','Cosme Damião e Doum','cosme-damiao-e-doum-15x13','15 x 13 cm','484','MC-484',1300,1040,false,0,0,'Imagem de Cosme Damião e Doum em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça pequena, com 15 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cosme Damião e Doum em gesso (15 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,19,15,550),
('umbanda-candomble','Ewá','ewa-24x11','24 x 11 cm','485','MC-485',1300,1040,false,0,0,'Ewá em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 24 x 11 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ewá em gesso (24 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,17,14,600),
('umbanda-candomble','Cigana','cigana-36x13','36 x 13 cm','024','MC-024',1560,1300,false,0,0,'Imagem de Cigana em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 36 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigana em gesso (36 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,19,15,1100),
('umbanda-candomble','Ogum','ogum-30x12','30 x 12 cm','023','MC-023',1560,1300,false,0,0,'Imagem de Ogum em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 30 x 12 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ogum em gesso (30 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,18,14,800),
('umbanda-candomble','Cigano','cigano-23x7','23 x 7 cm','483','MC-483',1300,1040,false,0,0,'Cigano em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 23 x 7 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cigano em gesso (23 x 7 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,13,12,350),
('umbanda-candomble','Orixa Oxum','orixa-oxum-31x13','31 x 13 cm','473','MC-473',1560,1300,false,0,0,'Imagem de Orixa Oxum em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 31 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Orixa Oxum em gesso (31 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,19,15,950),
('umbanda-candomble','Iansã M','iansa-m-30x12','30 x 12 cm','019','MC-019',1560,1300,false,0,0,'Iansã M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 30 x 12 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Iansã M em gesso (30 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,18,14,800),
('umbanda-candomble','Cabocla','cabocla-27x10','27 x 10 cm','020','MC-020',1300,1040,false,0,0,'Imagem de Cabocla em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 27 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabocla em gesso (27 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,16,13,550),
('umbanda-candomble','Oxossi','oxossi-25x14','25 x 14 cm','016','MC-016',1560,1300,false,6490,4540,'Imagem de Oxossi em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 25 x 14 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Oxossi em gesso (25 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,20,16,900),
('umbanda-candomble','Tata Caveira','tata-caveira-17x7','17 x 7 cm','018','MC-018',1300,1040,false,0,0,'Imagem de Tata Caveira em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 17 x 7 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tata Caveira em gesso (17 x 7 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,13,12,300),
('umbanda-candomble','Maria Navalha','maria-navalha-40x11','40 x 11 cm','017','MC-017',1950,1560,false,0,0,'Imagem de Maria Navalha em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 40 x 11 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Maria Navalha em gesso (40 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,17,14,900),
('umbanda-candomble','Exu Mirim','exu-mirim-24x10','24 x 10 cm','516','MC-516',1300,1040,false,0,0,'Imagem de Exu Mirim em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 24 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Mirim em gesso (24 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,16,13,500),
('umbanda-candomble','Exu Tranca Rua','exu-tranca-rua-22x7','22 x 7 cm','475','MC-475',1300,1040,false,5490,3840,'Exu Tranca Rua em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 22 x 7 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Exu Tranca Rua em gesso (22 x 7 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,13,12,350),
('umbanda-candomble','Casal Preto Velho PP','casal-preto-velho-pp-14x12','14 x 12 cm','009','MC-009',1300,1040,false,0,0,'Imagem de Casal Preto Velho PP em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça pequena, com 14 x 12 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Casal Preto Velho PP em gesso (14 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,18,14,450),
('umbanda-candomble','Preta Velha M','preta-velha-m-30x13','30 x 13 cm','014','MC-014',2080,1820,false,8990,6290,'Imagem de Preta Velha M em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 30 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Preta Velha M em gesso (30 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,19,15,950),
('umbanda-candomble','Preto Velho M','preto-velho-m-33x13','33 x 13 cm','013','MC-013',2080,1820,false,8990,6290,'Preto Velho M em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 33 x 13 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Preto Velho M em gesso (33 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,19,15,1000),
('umbanda-candomble','Preta Velha P','preta-velha-p-18x8','18 x 8 cm','477','MC-477',1300,1040,false,0,0,'Preta Velha P em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça média, com 18 x 8 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Preta Velha P em gesso (18 x 8 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,14,12,350),
('umbanda-candomble','Preto Velho P','preto-velho-p-20x10','20 x 10 cm','476','MC-476',1300,1040,false,0,0,'Imagem de Preto Velho P em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 20 x 10 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Preto Velho P em gesso (20 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,16,13,450),
('umbanda-candomble','Zé pilintra Sentado','ze-pilintra-sentado-22x08','22 x 08 cm','007','MC-007',1300,1040,false,0,0,'Imagem de Zé pilintra Sentado em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça média, com 22 x 08 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Zé pilintra Sentado em gesso (22 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,14,12,400),
('umbanda-candomble','Zé Pilintra no Poste','ze-pilintra-no-poste-31x14','31 x 14 cm','008','MC-008',1560,1300,false,0,0,'Imagem de Zé Pilintra no Poste em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 31 x 14 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Zé Pilintra no Poste em gesso (31 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,20,16,1100),
('umbanda-candomble','Mandala de Oxossí','mandala-de-oxossi-36x36','36 x 36 cm','003','MC-003',2600,2210,false,0,0,'Mandala de Oxossí é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 36 x 36 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala de Oxossí em gesso (36 x 36 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,42,9,1700),
('umbanda-candomble','Mandala de Obá','mandala-de-oba-36x36','36 x 36 cm','002','MC-002',2600,2210,false,0,0,'Mandala de Obá é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 36 x 36 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala de Obá em gesso (36 x 36 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,42,9,1700),
('umbanda-candomble','Mandala de Ossain','mandala-de-ossain-36x36','36 x 36 cm','001','MC-001',2600,2210,false,0,0,'Mandala de Ossain é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado. Peça grande, com 36 x 36 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala de Ossain em gesso (36 x 36 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,42,9,1700),
('decoracao','Estátua Abstrata','estatua-abstrata-43x13','43 x 13 cm','292','MC-292',1560,1300,false,0,0,'Estátua Abstrata em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 43 x 13 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Estátua Abstrata em gesso (43 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,19,15,1250),
('catolicos','Anjinho do Calice','anjinho-do-calice-27x10','27 x 10 cm','291','MC-291',1300,910,false,0,0,'Imagem de Anjinho do Calice em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 27 x 10 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Anjinho do Calice em gesso (27 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,16,13,550),
('decoracao','Ônibus','onibus-16x30','16 x 30 cm','290','MC-290',1300,910,false,0,0,'Ônibus em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça média, com 16 x 30 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ônibus em gesso (16 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,22,17,1350),
('vasos-e-colunas','Fruteira dos Anjos','fruteira-dos-anjos-56x22','56 x 22 cm','289','MC-289',3900,3250,false,0,0,'Fruteira dos Anjos é uma peça em gesso para mesa e aparador, bonita sozinha ou com frutas e enfeites. Peça grande, com 56 x 22 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Fruteira dos Anjos em gesso (56 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',62,28,21,4300),
('decoracao','Romeo e Julieta Despidos','romeo-e-julieta-despidos-57x19','57 x 19 cm','288','MC-288',2340,1950,false,0,0,'Romeo e Julieta Despidos em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça grande, com 57 x 19 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Romeo e Julieta Despidos em gesso (57 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',63,25,19,3300),
('decoracao','Justiça G','justica-g-65x19','65 x 19 cm','287','MC-287',3900,3250,false,0,0,'Justiça G em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 65 x 19 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Justiça G em gesso (65 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',71,25,19,3750),
('decoracao','Justiça P','justica-p-38x10','38 x 10 cm','286','MC-286',1560,1300,false,0,0,'Justiça P em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 38 x 10 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Justiça P em gesso (38 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,16,13,750),
('catolicos','Menina do Calice','menina-do-calice-70x27','70 x 27 cm','285','MC-285',3900,3250,false,0,0,'Menina do Calice em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 70 x 27 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Menina do Calice em gesso (70 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',76,33,25,8000),
('decoracao','Menina do Vaso','menina-do-vaso-70x30','70 x 30 cm','284','MC-284',3900,3250,false,0,0,'Menina do Vaso: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 70 x 30 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Menina do Vaso em gesso (70 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',76,36,27,9850),
('decoracao','Jornaleiro','jornaleiro-66x24','66 x 24 cm','283','MC-283',3900,3250,false,0,0,'Jornaleiro em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 66 x 24 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Jornaleiro em gesso (66 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',72,30,23,6000),
('decoracao','Camponesa','camponesa-43x18','43 x 18 cm','282','MC-282',1950,1560,false,0,0,'Camponesa em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 43 x 18 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Camponesa em gesso (43 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,24,19,2300),
('catolicos','Menino do Calice','menino-do-calice-32x18','32 x 18 cm','281','MC-281',1560,1300,false,0,0,'Imagem de Menino do Calice em gesso, com feições delicadas e detalhes bem marcados. Peça grande, com 32 x 18 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Menino do Calice em gesso (32 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,24,19,1750),
('decoracao','Casal de Crianças','casal-de-criancas-66x59','66 x 59 cm','280','MC-280',15600,13000,false,0,0,'Casal de Crianças em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 66 x 59 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Casal de Crianças em gesso (66 x 59 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',72,65,47,30000),
('decoracao','Casal de Crianças com Gato','casal-de-criancas-com-gato-66x59','66 x 59 cm','279','MC-279',15600,13000,false,0,0,'Casal de Crianças com Gato em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça grande, com 66 x 59 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Casal de Crianças com Gato em gesso (66 x 59 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',72,65,47,30000),
('decoracao','Casal de Bailarinos','casal-de-bailarinos-42x20','42 x 20 cm','278','MC-278',1950,1560,false,0,0,'Casal de Bailarinos em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 42 x 20 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Casal de Bailarinos em gesso (42 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,26,20,2750),
('esoterico','Cranio PP','cranio-pp-9x5','9 x 5 cm','480','MC-480',780,520,false,0,0,'Cranio PP em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça pequena, com 9 x 5 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cranio PP em gesso (9 x 5 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,11,200),
('decoracao','Casal Namorados','casal-namorados-37x13','37 x 13 cm','277','MC-277',1950,1560,false,0,0,'Casal Namorados em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça grande, com 37 x 13 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Casal Namorados em gesso (37 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,19,15,1100),
('esoterico','Caveira Pirata','caveira-pirata-12x15','12 x 15 cm','273','MC-273',910,650,false,0,0,'Caveira Pirata em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça pequena, com 12 x 15 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Caveira Pirata em gesso (12 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,18,14,500),
('esoterico','Cranio','cranio-15x19','15 x 19 cm','272','MC-272',910,650,false,0,0,'Cranio em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça média, com 15 x 19 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cranio em gesso (15 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,21,16,800),
('esoterico','Caveira Mexicana','caveira-mexicana-11x14','11 x 14 cm','271','MC-271',910,650,false,0,0,'Caveira Mexicana em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça pequena, com 11 x 14 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Caveira Mexicana em gesso (11 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,17,14,400),
('decoracao','Carro Forte','carro-forte-16x33','16 x 33 cm','270','MC-270',1300,910,false,0,0,'Carro Forte em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça grande, com 16 x 33 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Carro Forte em gesso (16 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,22,17,1450),
('decoracao','Pickup Hot','pickup-hot-9x20','9 x 20 cm','268','MC-268',1040,780,false,0,0,'Pickup Hot em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 9 x 20 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pickup Hot em gesso (9 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,15,12,400),
('decoracao','Kombi Praiana M','kombi-praiana-m-16x23','16 x 23 cm','267','MC-267',1040,780,false,0,0,'Kombi Praiana M em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 16 x 23 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kombi Praiana M em gesso (16 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,22,17,1050),
('decoracao','Fusca Praiano','fusca-praiano-11x17','11 x 17 cm','266','MC-266',1040,780,false,0,0,'Fusca Praiano em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 11 x 17 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Fusca Praiano em gesso (11 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,17,14,450),
('decoracao','Kombi Praiana P','kombi-praiana-p-12x18','12 x 18 cm','265','MC-265',1040,780,false,0,0,'Kombi Praiana P em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça média, com 12 x 18 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kombi Praiana P em gesso (12 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',24,18,14,550),
('decoracao','Carro Calhanbeque','carro-calhanbeque-10x19','10 x 19 cm','264','MC-264',1040,780,false,0,0,'Carro Calhanbeque em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 10 x 19 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Carro Calhanbeque em gesso (10 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,16,13,450),
('decoracao','Fusca Conversivel','fusca-conversivel-09x15','09 x 15 cm','263','MC-263',1040,780,false,0,0,'Fusca Conversivel em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça pequena, com 09 x 15 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Fusca Conversivel em gesso (09 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,15,12,350),
('decoracao','Carro Limousine','carro-limousine-07x28','07 x 28 cm','262','MC-262',1040,780,false,0,0,'Carro Limousine em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça média, com 07 x 28 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Carro Limousine em gesso (07 x 28 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,13,12,400),
('decoracao','Carro Cadillac','carro-cadillac-15x20','15 x 20 cm','261','MC-261',1040,780,false,0,0,'Carro Cadillac em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 15 x 20 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Carro Cadillac em gesso (15 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,21,16,850),
('decoracao','Quadro Banheiro','quadro-banheiro-11x13','11 x 13 cm','260','MC-260',910,650,false,0,0,'Quadro Banheiro: quadro em relevo de gesso, feito para ir direto na parede. Peça pequena, com 11 x 13 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Banheiro em gesso (11 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,17,9,300),
('decoracao','Quadro Sala com Lareira','quadro-sala-com-lareira-11x13','11 x 13 cm','259','MC-259',910,650,false,0,0,'Quadro Sala com Lareira é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça pequena, com 11 x 13 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Sala com Lareira em gesso (11 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,17,9,300),
('decoracao','Mini Par de Tênis','mini-par-de-tenis-4x9','4 x 9 cm','258','MC-258',650,390,false,0,0,'Mini Par de Tênis em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça pequena, com 4 x 9 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini Par de Tênis em gesso (4 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,10,200),
('decoracao','Quadro Quarto','quadro-quarto-12x14','12 x 14 cm','257','MC-257',910,650,false,0,0,'Quadro Quarto é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça pequena, com 12 x 14 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Quarto em gesso (12 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,18,9,350),
('catolicos','Menina Orando','menina-orando-16x8','16 x 8 cm','256','MC-256',910,650,false,0,0,'Imagem de Menina Orando em gesso, com feições delicadas e detalhes bem marcados. Peça média, com 16 x 8 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Menina Orando em gesso (16 x 8 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',22,14,12,300),
('catolicos','Menino Orando','menino-orando-15x7','15 x 7 cm','255','MC-255',910,650,false,0,0,'Menino Orando em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça pequena, com 15 x 7 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Menino Orando em gesso (15 x 7 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,13,12,300),
('decoracao','Quadro Casal Crianças','quadro-casal-criancas-26x19','26 x 19 cm','254','MC-254',910,650,false,0,0,'Quadro Casal Crianças: quadro em relevo de gesso, feito para ir direto na parede. Peça média, com 26 x 19 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Casal Crianças em gesso (26 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,25,9,750),
('futebol','Taça da Copa','taca-da-copa-30x10','30 x 10 cm','253','MC-253',1300,910,false,0,0,'Taça da Copa em gesso, para torcedores que levam o time para a decoração. Peça média, com 30 x 10 cm (altura x largura). Vai bem no escritório, no quarto, no bar de casa e na área do churrasco.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Taça da Copa em gesso (30 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,16,13,600),
('decoracao','Quadro Casinha','quadro-casinha-25x11','25 x 11 cm','252','MC-252',1040,780,false,0,0,'Quadro Casinha é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça média, com 25 x 11 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Casinha em gesso (25 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,17,9,450),
('decoracao','Menina com Skate','menina-com-skate-20x9','20 x 9 cm','251','MC-251',1040,780,false,0,0,'Menina com Skate em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 20 x 9 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Menina com Skate em gesso (20 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,15,12,400),
('futebol','Quadro Santos','quadro-santos-35x35','35 x 35 cm','250','MC-250',1300,910,false,0,0,'Quadro Santos é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça grande, com 35 x 35 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Santos em gesso (35 x 35 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,41,9,1600),
('decoracao','Busto Expositor','busto-expositor-45x25','45 x 25 cm','249','MC-249',2210,1950,false,0,0,'Busto Expositor: busto em gesso com acabamento escultórico, peça de destaque para estante, mesa ou ateliê. Peça grande, com 45 x 25 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto Expositor em gesso (45 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,31,24,4500),
('futebol','Quadro São Paulo','quadro-sao-paulo-24x24','24 x 24 cm','245','MC-245',1300,910,false,0,0,'Quadro São Paulo é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça média, com 24 x 24 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro São Paulo em gesso (24 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,30,9,850),
('natal-datas','Papai Noel com Livro','papai-noel-com-livro-30x14','30 x 14 cm','243','MC-243',1560,1300,false,0,0,'Papai Noel com Livro em gesso, peça para deixar a casa no clima da data. Peça média, com 30 x 14 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Papai Noel com Livro em gesso (30 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,20,16,1050),
('natal-datas','Papai Noel Presente','papai-noel-presente-21x10','21 x 10 cm','242','MC-242',1300,1040,false,0,0,'Papai Noel Presente em gesso, peça para deixar a casa no clima da data. Peça média, com 21 x 10 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Papai Noel Presente em gesso (21 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,16,13,450),
('natal-datas','Papai Noel Sino','papai-noel-sino-21x10','21 x 10 cm','241','MC-241',1300,1040,false,0,0,'Papai Noel Sino em gesso, peça para deixar a casa no clima da data. Peça média, com 21 x 10 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Papai Noel Sino em gesso (21 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,16,13,450),
('natal-datas','Papai Noel','papai-noel-38x18','38 x 18 cm','240','MC-240',1950,1560,false,0,0,'Papai Noel em gesso: decoração temática que volta todo ano para a estante e a mesa. Peça grande, com 38 x 18 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Papai Noel em gesso (38 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,24,19,2050),
('natal-datas','Papai Noel do Surf','papai-noel-do-surf-17x9','17 x 9 cm','239','MC-239',1040,780,false,0,0,'Papai Noel do Surf em gesso: decoração temática que volta todo ano para a estante e a mesa. Peça média, com 17 x 9 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Papai Noel do Surf em gesso (17 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,15,12,350),
('vasos-e-colunas','Fruteira','fruteira-40x13','40 x 13 cm','244','MC-244',2860,2600,false,0,0,'Fruteira: peça de gesso para centro de mesa, aparador ou buffet. Peça grande, com 40 x 13 cm (altura x largura). Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Fruteira em gesso (40 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,19,15,1200),
('decoracao','Beijo de Mãe','beijo-de-mae-29x13','29 x 13 cm','238','MC-238',1300,910,false,0,0,'Beijo de Mãe em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça média, com 29 x 13 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Beijo de Mãe em gesso (29 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,19,15,900),
('decoracao','Gladiador','gladiador-19x24','19 x 24 cm','237','MC-237',1560,1300,false,0,0,'Gladiador em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça média, com 19 x 24 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gladiador em gesso (19 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,25,19,1500),
('personagens','Bob Marley','bob-marley-21x12','21 x 12 cm','236','MC-236',1040,780,false,0,0,'Bob Marley em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 21 x 12 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bob Marley em gesso (21 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,18,14,600),
('decoracao','Rosto Pensadora','rosto-pensadora-41x11','41 x 11 cm','478','MC-478',1950,1560,false,0,0,'Rosto Pensadora em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça grande, com 41 x 11 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Rosto Pensadora em gesso (41 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',47,17,14,900),
('umbanda-candomble','Mini lança','mini-lanca-14x4','14 x 4 cm','514','MC-514',520,260,false,0,0,'Mini lança em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça pequena, com 14 x 4 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini lança em gesso (14 x 4 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,12,10,200),
('decoracao','Mini concha','mini-concha-5x5','5 x 5 cm','513','MC-513',520,260,false,0,0,'Mini concha em gesso, peça decorativa de personalidade para salas, quartos e escritórios. Peça pequena, com 5 x 5 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mini concha em gesso (5 x 5 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,11,11,200),
('decoracao','Trio Estatuas Pensadoras','trio-estatuas-pensadoras-12x08','12 x 08 cm','515','MC-515',1560,1300,false,0,0,'Trio Estatuas Pensadoras em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça pequena, com 12 x 08 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Trio Estatuas Pensadoras em gesso (12 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',18,14,12,250),
('esoterico','Deusa Vênus G','deusa-venus-g-82x25','82 x 25 cm','144','MC-144',4550,4160,false,0,0,'Deusa Vênus G em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça grande, com 82 x 25 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deusa Vênus G em gesso (82 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',88,31,24,8050),
('esoterico','Deusa Vênus P','deusa-venus-p-25x7','25 x 7 cm','175','MC-175',1560,1300,false,0,0,'Deusa Vênus P em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça média, com 25 x 7 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deusa Vênus P em gesso (25 x 7 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,13,12,400),
('decoracao','Busto de Davi M','busto-de-davi-m-41x22','41 x 22 cm','173','MC-173',2600,2340,false,0,0,'Busto de Davi M é um busto em gesso de linhas clássicas, muito usado em decoração e como modelo de desenho. Peça grande, com 41 x 22 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto de Davi M em gesso (41 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',47,28,21,3200),
('decoracao','Busto de Davi P','busto-de-davi-p-19x31','19 x 31 cm','177','MC-177',1950,1560,false,0,0,'Busto de Davi P: busto em gesso com acabamento escultórico, peça de destaque para estante, mesa ou ateliê. Peça grande, com 19 x 31 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto de Davi P em gesso (19 x 31 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,25,19,1850),
('esoterico','Busto de Éros','busto-de-eros-19x31','19 x 31 cm','180','MC-180',1950,1560,false,0,0,'Busto de Éros é um busto em gesso de linhas clássicas, muito usado em decoração e como modelo de desenho. Peça grande, com 19 x 31 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto de Éros em gesso (19 x 31 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,25,19,1850),
('esoterico','Busto de Àrtemis','busto-de-artemis-19x31','19 x 31 cm','179','MC-179',1950,1560,false,0,0,'Busto de Àrtemis: busto em gesso com acabamento escultórico, peça de destaque para estante, mesa ou ateliê. Peça grande, com 19 x 31 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto de Àrtemis em gesso (19 x 31 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,25,19,1850),
('decoracao','Busto de Beethoven','busto-de-beethoven-19x31','19 x 31 cm','176','MC-176',1950,1560,false,0,0,'Busto de Beethoven é um busto em gesso de linhas clássicas, muito usado em decoração e como modelo de desenho. Peça grande, com 19 x 31 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto de Beethoven em gesso (19 x 31 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,25,19,1850),
('esoterico','Busto de proserpina','busto-de-proserpina-19x31','19 x 31 cm','178','MC-178',1950,1560,false,0,0,'Busto de proserpina: busto em gesso com acabamento escultórico, peça de destaque para estante, mesa ou ateliê. Peça grande, com 19 x 31 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto de proserpina em gesso (19 x 31 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,25,19,1850),
('esoterico','Dragão da Caixa','dragao-da-caixa-39x17','39 x 17 cm','172','MC-172',3250,2860,false,0,0,'Dragão da Caixa em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça grande, com 39 x 17 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Dragão da Caixa em gesso (39 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,23,18,1900),
('esoterico','Dragão da Moeda','dragao-da-moeda-33x22','33 x 22 cm','171','MC-171',3250,2860,false,0,0,'Dragão da Moeda em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça grande, com 33 x 22 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Dragão da Moeda em gesso (33 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,28,21,2600),
('esoterico','Esfinge G','esfinge-g-29x40','29 x 40 cm','160','MC-160',2600,2340,false,0,0,'Esfinge G em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça grande, com 29 x 40 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Esfinge G em gesso (29 x 40 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,35,26,5350),
('esoterico','Cabeça de Tutakamon','cabeca-de-tutakamon-33x27','33 x 27 cm','159','MC-159',3250,2860,false,0,0,'Cabeça de Tutakamon em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça grande, com 33 x 27 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabeça de Tutakamon em gesso (33 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,33,25,3850),
('esoterico','Esfinge P','esfinge-p-13x16','13 x 16 cm','158','MC-158',1300,1040,false,0,0,'Esfinge P em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça média, com 13 x 16 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Esfinge P em gesso (13 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',22,19,15,550),
('esoterico','Esfinge M','esfinge-m-21x30','21 x 30 cm','157','MC-157',1950,1560,false,0,0,'Esfinge M em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística. Peça média, com 21 x 30 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Esfinge M em gesso (21 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,27,21,2200),
('catolicos','Samaritana','samaritana-75x20','75 x 20 cm','146','MC-146',4550,4160,false,0,0,'Samaritana em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos. Peça grande, com 75 x 20 cm (altura x largura). Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Samaritana em gesso (75 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',81,26,20,4750),
('esoterico','Deus da Fortuna','deus-da-fortuna-77x27','77 x 27 cm','145','MC-145',4550,4160,false,0,0,'Deus da Fortuna em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça grande, com 77 x 27 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deus da Fortuna em gesso (77 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',83,33,25,8800),
('etnias','Madame de Chapéu e Bolsa','madame-de-chapeu-e-bolsa-44x12','44 x 12 cm','162','MC-162',1950,1560,false,0,0,'Madame de Chapéu e Bolsa em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 44 x 12 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Madame de Chapéu e Bolsa em gesso (44 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,18,14,1100),
('umbanda-candomble','Escultura Bahiana','escultura-bahiana-37x17','37 x 17 cm','164','MC-164',1950,1560,false,0,0,'Escultura Bahiana em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho. Peça grande, com 37 x 17 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Escultura Bahiana em gesso (37 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,23,18,1800),
('etnias','Mascara Africana','mascara-africana-60x18','60 x 18 cm','123','MC-123',3250,2860,false,0,0,'Mascara Africana é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque. Peça grande, com 60 x 18 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Africana em gesso (60 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,24,9,1450),
('etnias','Madame de Barro Turbante G 20','madame-de-barro-turbante-g-20',null,'154','MC-154',2340,1950,false,0,0,'Madame de Barro Turbante G 20 em gesso, peça de decoração com traços culturais marcantes. Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Madame de Barro Turbante G 20 em gesso, crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,18,14,600),
('etnias','Madame de Barro M','madame-de-barro-m-59x13','59 x 13 cm','151','MC-151',2340,1950,false,0,0,'Madame de Barro M em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 59 x 13 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Madame de Barro M em gesso (59 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',65,19,15,1700),
('etnias','Madame de Barro Vestido Liso','madame-de-barro-vestido-liso-44x17','44 x 17 cm','148','MC-148',1950,1560,false,0,0,'Madame de Barro Vestido Liso em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 44 x 17 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Madame de Barro Vestido Liso em gesso (44 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,23,18,2100),
('etnias','Madame de Barro Vestido Detalhado','madame-de-barro-vestido-detalhado-42x18','42 x 18 cm','147','MC-147',1950,1560,false,0,0,'Madame de Barro Vestido Detalhado em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 42 x 18 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Madame de Barro Vestido Detalhado em gesso (42 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,24,19,2250),
('etnias','Madame de Barro de Chapéu','madame-de-barro-de-chapeu-44x14','44 x 14 cm','150','MC-150',1950,1560,false,0,0,'Madame de Barro de Chapéu em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 44 x 14 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Madame de Barro de Chapéu em gesso (44 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,20,16,1450),
('etnias','Madame de Barro Grávida','madame-de-barro-gravida-39x13','39 x 13 cm','149','MC-149',1950,1560,false,0,0,'Madame de Barro Grávida em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 39 x 13 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Madame de Barro Grávida em gesso (39 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,19,15,1150),
('etnias','Mascara Africana Detalhada M','mascara-africana-detalhada-m-51x12','51 x 12 cm','118','MC-118',2600,2210,false,0,0,'Mascara Africana Detalhada M: máscara decorativa de gesso para parede, com traços marcantes. Peça grande, com 51 x 12 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Africana Detalhada M em gesso (51 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',57,18,9,900),
('etnias','Mascara Africana Coruja M','mascara-africana-coruja-m-48x12','48 x 12 cm','117','MC-117',2600,2210,false,0,0,'Mascara Africana Coruja M é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque. Peça grande, com 48 x 12 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Africana Coruja M em gesso (48 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,18,9,850),
('etnias','Mascara Africana Tartaruga M','mascara-africana-tartaruga-m-49x11','49 x 11 cm','120','MC-120',2600,2210,false,0,0,'Mascara Africana Tartaruga M é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque. Peça grande, com 49 x 11 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Africana Tartaruga M em gesso (49 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',55,17,9,800),
('animais','Mascara de Elefante','mascara-de-elefante-96x16','96 x 16 cm','119','MC-119',3900,3250,false,0,0,'Mascara de Elefante é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque. Peça grande, com 96 x 16 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara de Elefante em gesso (96 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',102,22,9,2000),
('etnias','Mascara de Balão G','mascara-de-balao-g-97x16','97 x 16 cm','122','MC-122',3900,3250,false,0,0,'Mascara de Balão G: máscara decorativa de gesso para parede, com traços marcantes. Peça grande, com 97 x 16 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara de Balão G em gesso (97 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',103,22,9,2000),
('etnias','Quadro Asteca G','quadro-asteca-g-100x15','100 x 15 cm','121','MC-121',3900,3250,false,0,0,'Quadro Asteca G: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 100 x 15 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Asteca G em gesso (100 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',106,21,9,1950),
('etnias','Africana com Jarro no Ombro','africana-com-jarro-no-ombro-47x10','47 x 10 cm','113','MC-113',2340,1950,false,0,0,'Africana com Jarro no Ombro em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 47 x 10 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana com Jarro no Ombro em gesso (47 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',53,16,13,850),
('etnias','Africana de vestido','africana-de-vestido-42x10','42 x 10 cm','110','MC-110',2340,1950,false,0,0,'Africana de vestido em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 42 x 10 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana de vestido em gesso (42 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,16,13,800),
('etnias','Africana Abstrata','africana-abstrata-43x14','43 x 14 cm','109','MC-109',2340,1950,false,0,0,'Africana Abstrata em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 43 x 14 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana Abstrata em gesso (43 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,20,16,1450),
('etnias','Africana dos dois potes','africana-dos-dois-potes-26x10','26 x 10 cm','108','MC-108',1560,1300,false,0,0,'Africana dos dois potes em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça média, com 26 x 10 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana dos dois potes em gesso (26 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,16,13,550),
('etnias','Africana com Jarro','africana-com-jarro-53x12','53 x 12 cm','106','MC-106',2340,1950,false,0,0,'Africana com Jarro em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 53 x 12 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana com Jarro em gesso (53 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',59,18,14,1300),
('etnias','Mãe Africana','mae-africana-45x15','45 x 15 cm','103','MC-103',2340,1950,false,0,0,'Mãe Africana em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 45 x 15 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mãe Africana em gesso (45 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,21,16,1700),
('etnias','Africana com tacho','africana-com-tacho-26x10','26 x 10 cm','102','MC-102',1560,1300,false,0,0,'Africana com tacho em gesso, peça de decoração com traços culturais marcantes. Peça média, com 26 x 10 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana com tacho em gesso (26 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,16,13,550),
('etnias','Madame com Vaso na Mão','madame-com-vaso-na-mao-55x17','55 x 17 cm','101','MC-101',2340,1950,false,0,0,'Madame com Vaso na Mão: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo. Peça grande, com 55 x 17 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Madame com Vaso na Mão em gesso (55 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',61,23,18,2600),
('etnias','Mãe africana com Vaso P','mae-africana-com-vaso-p',null,'100','MC-100',1560,1300,false,0,0,'Mãe africana com Vaso P é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mãe africana com Vaso P em gesso, crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,18,14,600),
('etnias','Mulher Africana P','mulher-africana-p-26x8','26 x 8 cm','099','MC-099',1560,1300,false,0,0,'Mulher Africana P em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça média, com 26 x 8 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mulher Africana P em gesso (26 x 8 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,14,12,400),
('etnias','Beijo Africano','beijo-africano-26x14','26 x 14 cm','098','MC-098',1300,1040,false,0,0,'Beijo Africano em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça média, com 26 x 14 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Beijo Africano em gesso (26 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,20,16,950),
('etnias','Africana com Ovelha','africana-com-ovelha-45x13','45 x 13 cm','097','MC-097',2340,1950,false,0,0,'Africana com Ovelha em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador. Peça grande, com 45 x 13 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana com Ovelha em gesso (45 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,19,15,1300),
('umbanda-candomble','Yalode','yalode-67x32','67 x 32 cm','081','MC-081',4550,4160,false,0,0,'Imagem de Yalode em gesso, com os detalhes e símbolos que fazem a diferença no altar. Peça grande, com 67 x 32 cm (altura x largura). Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Yalode em gesso (67 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',73,38,28,10700),
('etnias','Africana com Vaso','africana-com-vaso-50x13','50 x 13 cm','096','MC-096',2340,1950,false,0,0,'Africana com Vaso é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas. Peça grande, com 50 x 13 cm (altura x largura). Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana com Vaso em gesso (50 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,19,15,1450),
('etnias','Africano sem Escudo','africano-sem-escudo-81x22','81 x 22 cm','076','MC-076',4550,4160,false,0,0,'Africano sem Escudo em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 81 x 22 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africano sem Escudo em gesso (81 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',87,28,21,6200),
('etnias','Africano com Escudo','africano-com-escudo-81x22','81 x 22 cm','077','MC-077',4550,4160,false,0,0,'Africano com Escudo em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 81 x 22 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africano com Escudo em gesso (81 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',87,28,21,6200),
('etnias','Africana de Laço','africana-de-laco-85x22','85 x 22 cm','075','MC-075',4550,4160,false,0,0,'Africana de Laço em gesso, peça de decoração com traços culturais marcantes. Peça grande, com 85 x 22 cm (altura x largura). Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Africana de Laço em gesso (85 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',91,28,21,6500),
('budas-oriental','Quadro Hindu Rama','quadro-hindu-rama-43x09','43 x 09 cm','116','MC-116',1950,1560,false,0,0,'Quadro Hindu Rama: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 43 x 09 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Hindu Rama em gesso (43 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,15,9,600),
('budas-oriental','Quadro Hindu Sita','quadro-hindu-sita-43x09','43 x 09 cm','115','MC-115',1950,1560,false,0,0,'Quadro Hindu Sita: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 43 x 09 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Hindu Sita em gesso (43 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,15,9,600),
('esoterico','Mandala da Paz','mandala-da-paz-30x30','30 x 30 cm','165','MC-165',2340,2080,false,0,0,'Mandala da Paz: mandala em relevo de gesso para parede, com desenho simétrico e cheio de detalhes. Peça média, com 30 x 30 cm (altura x largura). Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mandala da Paz em gesso (30 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,36,9,1200),
('budas-oriental','Ganesha P','ganesha-p-26x19','26 x 19 cm','088','MC-088',1950,1560,false,8490,5940,'Ganesha P em gesso, para trazer calma e equilíbrio à decoração. Peça média, com 26 x 19 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ganesha P em gesso (26 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,25,19,1600),
('budas-oriental','Mascara Ganesha','mascara-ganesha-27x20','27 x 20 cm','095','MC-095',1950,1560,false,0,0,'Mascara Ganesha é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque. Peça média, com 27 x 20 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara Ganesha em gesso (27 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,26,9,800),
('budas-oriental','Buda Flor de Lotús','buda-flor-de-lotus-15x7','15 x 7 cm','169','MC-169',910,650,false,0,0,'Buda Flor de Lotús em gesso, para trazer calma e equilíbrio à decoração. Peça pequena, com 15 x 7 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Buda Flor de Lotús em gesso (15 x 7 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,13,12,300),
('budas-oriental','Cabeça de Buda com Base','cabeca-de-buda-com-base-22x9','22 x 9 cm','486','MC-486',1560,1300,false,0,0,'Cabeça de Buda com Base em gesso, para trazer calma e equilíbrio à decoração. Peça média, com 22 x 9 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabeça de Buda com Base em gesso (22 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,15,12,400),
('budas-oriental','Mascara de Buda','mascara-de-buda-23x15','23 x 15 cm','126','MC-126',1560,1300,false,0,0,'Mascara de Buda: máscara decorativa de gesso para parede, com traços marcantes. Peça média, com 23 x 15 cm (altura x largura). Ganha muita força com pintura em tons terrosos, pátina ou dourado.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mascara de Buda em gesso (23 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,21,9,550),
('budas-oriental','Buda Fofinho','buda-fofinho-20x15','20 x 15 cm','085','MC-085',1300,910,false,0,0,'Buda Fofinho em gesso: peça de inspiração oriental que combina com cantos de meditação, salas e escritórios. Peça média, com 20 x 15 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Buda Fofinho em gesso (20 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,21,16,850),
('budas-oriental','Buda Sentado P','buda-sentado-p-19x17','19 x 17 cm','084','MC-084',1300,910,false,0,0,'Buda Sentado P em gesso, para trazer calma e equilíbrio à decoração. Peça média, com 19 x 17 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Buda Sentado P em gesso (19 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,23,18,1000),
('budas-oriental','Buda da Fortuna','buda-da-fortuna-44x22','44 x 22 cm','083','MC-083',3250,2860,false,14990,10490,'Buda da Fortuna em gesso, para trazer calma e equilíbrio à decoração. Peça grande, com 44 x 22 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Buda da Fortuna em gesso (44 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,28,21,3400),
('budas-oriental','Budas do Segredo','budas-do-segredo-12x11','12 x 11 cm','170','MC-170',910,650,false,0,0,'Budas do Segredo em gesso: peça de inspiração oriental que combina com cantos de meditação, salas e escritórios. Peça pequena, com 12 x 11 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Budas do Segredo em gesso (12 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',18,17,14,350),
('budas-oriental','Buda Incensário','buda-incensario-10x9','10 x 9 cm','174','MC-174',910,650,false,0,0,'Buda Incensário é um incensário em gesso que deixa o canto de meditação ou o altar mais bonito. Peça pequena, com 10 x 9 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Buda Incensário em gesso (10 x 9 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,15,12,250),
('budas-oriental','Budinha da Leitura','budinha-da-leitura-9x12','9 x 12 cm','168','MC-168',910,650,false,0,0,'Budinha da Leitura em gesso, para trazer calma e equilíbrio à decoração. Peça pequena, com 9 x 12 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Budinha da Leitura em gesso (9 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',18,15,12,300),
('budas-oriental','Budinha da Folha','budinha-da-folha-9x8','9 x 8 cm','167','MC-167',910,650,false,0,0,'Budinha da Folha em gesso: peça de inspiração oriental que combina com cantos de meditação, salas e escritórios. Peça pequena, com 9 x 8 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Budinha da Folha em gesso (9 x 8 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,14,12,250),
('budas-oriental','Trio Mini Budinha','trio-mini-budinha-11x7','11 x 7 cm','166','MC-166',1950,1560,false,0,0,'Trio Mini Budinha em gesso, para trazer calma e equilíbrio à decoração. Peça pequena, com 11 x 7 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Trio Mini Budinha em gesso (11 x 7 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,13,12,250),
('budas-oriental','Trio Budas M','trio-budas-m-23x13','23 x 13 cm','090','MC-090',2600,2210,false,0,0,'Trio Budas M em gesso: peça de inspiração oriental que combina com cantos de meditação, salas e escritórios. Peça média, com 23 x 13 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Trio Budas M em gesso (23 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,19,15,750),
('budas-oriental','Quadro de Buda','quadro-de-buda-38x23','38 x 23 cm','474','MC-474',2340,1950,false,0,0,'Quadro de Buda: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 38 x 23 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro de Buda em gesso (38 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,29,9,1200),
('budas-oriental','Buda Tibetano','buda-tibetano-45x27','45 x 27 cm','087','MC-087',3250,2860,false,0,0,'Buda Tibetano em gesso: peça de inspiração oriental que combina com cantos de meditação, salas e escritórios. Peça grande, com 45 x 27 cm (altura x largura). Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Buda Tibetano em gesso (45 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,33,25,5200),
('esoterico','Deusa da Fortuna','deusa-da-fortuna-28x17','28 x 17 cm','092','MC-092',1560,1300,false,0,0,'Deusa da Fortuna em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça média, com 28 x 17 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deusa da Fortuna em gesso (28 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,23,18,1400),
('esoterico','Deus da Fortuna','deus-da-fortuna-28x19','28 x 19 cm','089','MC-089',1560,1300,false,0,0,'Deus da Fortuna em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia. Peça média, com 28 x 19 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Deus da Fortuna em gesso (28 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,25,19,1700),
('animais','Porco P','porco-p-19x20','19 x 20 cm','378','MC-378',1300,910,false,0,0,'Porco P em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 19 x 20 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco P em gesso (19 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,25,19,1250),
('animais','Porco G','porco-g-20x30','20 x 30 cm','377','MC-377',1300,910,false,0,0,'Porco G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 20 x 30 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco G em gesso (20 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,26,20,2000),
('animais','Porco Marajoara','porco-marajoara-21x27','21 x 27 cm','376','MC-376',1300,910,false,0,0,'Porco Marajoara em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 21 x 27 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco Marajoara em gesso (21 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,27,21,2000),
('animais','Porco do Sifrão','porco-do-sifrao-21x31','21 x 31 cm','375','MC-375',1300,910,false,0,0,'Porco do Sifrão em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 21 x 31 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco do Sifrão em gesso (21 x 31 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,27,21,2250),
('animais','Porcão','porcao-24x46','24 x 46 cm','374','MC-374',2600,2210,false,0,0,'Porcão em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 24 x 46 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porcão em gesso (24 x 46 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',52,30,23,4250),
('animais','Porco Base Redonda','porco-base-redonda-13x20','13 x 20 cm','373','MC-373',1300,910,false,0,0,'Porco Base Redonda em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 13 x 20 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco Base Redonda em gesso (13 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,19,15,650),
('animais','Porco Fucinho','porco-fucinho-14x14','14 x 14 cm','372','MC-372',1300,910,false,0,0,'Porco Fucinho em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça pequena, com 14 x 14 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco Fucinho em gesso (14 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,20,16,550),
('animais','Porco Pig','porco-pig-13x12','13 x 12 cm','371','MC-371',1300,910,false,0,0,'Porco Pig em gesso, escultura de animal com detalhes bem trabalhados. Peça pequena, com 13 x 12 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco Pig em gesso (13 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,18,14,450),
('animais','Porco Sentado','porco-sentado-25x18','25 x 18 cm','370','MC-370',1300,910,false,0,0,'Porco Sentado em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 25 x 18 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco Sentado em gesso (25 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,24,19,1400),
('animais','Porco de Cartola','porco-de-cartola-32x15','32 x 15 cm','369','MC-369',1300,910,false,0,0,'Porco de Cartola em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 32 x 15 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco de Cartola em gesso (32 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,21,16,1250),
('animais','Porco de Base','porco-de-base-34x18','34 x 18 cm','321','MC-321',1300,910,false,0,0,'Porco de Base em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 34 x 18 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco de Base em gesso (34 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,24,19,1850),
('animais','Porquinha de Saia','porquinha-de-saia-26x18','26 x 18 cm','368','MC-368',1300,910,false,0,0,'Porquinha de Saia em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 26 x 18 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porquinha de Saia em gesso (26 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,24,19,1450),
('animais','Porco M','porco-m-24x17','24 x 17 cm','379','MC-379',1300,910,false,0,0,'Porco M em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 24 x 17 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Porco M em gesso (24 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,23,18,1200),
('animais','Trio de Castores','trio-de-castores-11x08','11 x 08 cm','324','MC-324',1560,1300,false,0,0,'Trio de Castores em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça pequena, com 11 x 08 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Trio de Castores em gesso (11 x 08 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,14,12,250),
('animais','Coelho','coelho-15x20','15 x 20 cm','304','MC-304',1300,910,false,0,0,'Coelho em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 15 x 20 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coelho em gesso (15 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,21,16,850),
('animais','Vaquinha Mimosa','vaquinha-mimosa-26x13','26 x 13 cm','366','MC-366',1300,910,false,0,0,'Vaquinha Mimosa em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 26 x 13 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaquinha Mimosa em gesso (26 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,19,15,800),
('animais','Vaca com Bezerro','vaca-com-bezerro-23x29','23 x 29 cm','365','MC-365',1300,910,false,0,0,'Vaca com Bezerro em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 23 x 29 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Vaca com Bezerro em gesso (23 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,29,22,2500),
('animais','Tartaruga','tartaruga-10x26','10 x 26 cm','355','MC-355',1300,910,false,0,0,'Tartaruga em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 10 x 26 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Tartaruga em gesso (10 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,16,13,550),
('animais','Peixe','peixe-23x32','23 x 32 cm','381','MC-381',1300,910,false,0,0,'Peixe em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 23 x 32 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Peixe em gesso (23 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,29,22,2750),
('animais','Sapo','sapo-20x25','20 x 25 cm','336','MC-336',1300,910,false,0,0,'Sapo em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 20 x 25 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sapo em gesso (20 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,26,20,1700),
('animais','Sapinho','sapinho-15x20','15 x 20 cm','337','MC-337',1300,910,false,0,0,'Sapinho em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 15 x 20 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Sapinho em gesso (15 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,21,16,850),
('animais','Casal de Sapo','casal-de-sapo-37x22','37 x 22 cm','314','MC-314',2600,2210,false,0,0,'Casal de Sapo em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 37 x 22 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Casal de Sapo em gesso (37 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,28,21,2900),
('animais','Kit Quadro de Borboletas 4 unid','kit-quadro-de-borboletas-4-unid-22x19','22 x 19 cm','363','MC-363',2860,2600,false,0,0,'Kit Quadro de Borboletas 4 unid é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça média, com 22 x 19 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kit Quadro de Borboletas 4 unid em gesso (22 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,25,9,650),
('futebol','Gavião Corinthians','gaviao-corinthians-16x20','16 x 20 cm','305','MC-305',1300,910,false,0,0,'Gavião Corinthians em gesso, para torcedores que levam o time para a decoração. Peça média, com 16 x 20 cm (altura x largura). Vai bem no escritório, no quarto, no bar de casa e na área do churrasco.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gavião Corinthians em gesso (16 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,22,17,950),
('animais','Gavião Asas Abertas','gaviao-asas-abertas-42x30','42 x 30 cm','316','MC-316',3250,2860,false,0,0,'Gavião Asas Abertas em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 42 x 30 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gavião Asas Abertas em gesso (42 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,36,27,5950),
('animais','Gavião G','gaviao-g-50x23','50 x 23 cm','383','MC-383',3250,2860,false,0,0,'Gavião G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 50 x 23 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gavião G em gesso (50 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,29,22,4200),
('animais','Gavião Cofre','gaviao-cofre-35x20','35 x 20 cm','384','MC-384',1300,910,false,0,0,'Gavião Cofre: cofrinho de gesso, decorativo e útil ao mesmo tempo. Peça grande, com 35 x 20 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gavião Cofre em gesso (35 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,26,20,2300),
('animais','Águia','aguia-37x24','37 x 24 cm','295','MC-295',1300,910,false,0,0,'Águia em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 37 x 24 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Águia em gesso (37 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',43,30,23,3450),
('animais','Coruja Pedraria','coruja-pedraria-23x10','23 x 10 cm','326','MC-326',1300,910,false,0,0,'Coruja Pedraria em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 23 x 10 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja Pedraria em gesso (23 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,16,13,500),
('animais','Coruja Tronco Reto','coruja-tronco-reto-27x14','27 x 14 cm','322','MC-322',1300,910,false,0,0,'Coruja Tronco Reto em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 27 x 14 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja Tronco Reto em gesso (27 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,20,16,950),
('animais','Corujão Base Nuvem','corujao-base-nuvem-43x25','43 x 25 cm','388','MC-388',2860,2600,false,0,0,'Corujão Base Nuvem em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 43 x 25 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Corujão Base Nuvem em gesso (43 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,31,24,4300),
('animais','Corujão Base Quadrada','corujao-base-quadrada-46x23','46 x 23 cm','387','MC-387',2860,2600,false,0,0,'Corujão Base Quadrada em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 46 x 23 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Corujão Base Quadrada em gesso (46 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',52,29,22,3900),
('animais','Coruja do Ninho','coruja-do-ninho-30x10','30 x 10 cm','315','MC-315',1300,910,false,0,0,'Coruja do Ninho em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 30 x 10 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja do Ninho em gesso (30 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,16,13,600),
('animais','Coruja com Filhote G','coruja-com-filhote-g-45x25','45 x 25 cm','317','MC-317',3250,2860,false,0,0,'Coruja com Filhote G em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 45 x 25 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja com Filhote G em gesso (45 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',51,31,24,4500),
('animais','Corujão Base Redonda','corujao-base-redonda-46x20','46 x 20 cm','386','MC-386',2860,2600,false,0,0,'Corujão Base Redonda em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 46 x 20 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Corujão Base Redonda em gesso (46 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',52,26,20,3000),
('animais','Corujão Cofre','corujao-cofre-29x15','29 x 15 cm','390','MC-390',1300,910,false,0,0,'Corujão Cofre é um cofrinho em gesso que vira enfeite na estante e presente certeiro. Peça média, com 29 x 15 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Corujão Cofre em gesso (29 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,21,16,1150),
('animais','Coruja Bolinha','coruja-bolinha-19x17','19 x 17 cm','389','MC-389',1300,910,false,0,0,'Coruja Bolinha em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 19 x 17 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja Bolinha em gesso (19 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,23,18,1000),
('esoterico','Incensário de Coruja','incensario-de-coruja-7x5','7 x 5 cm','346','MC-346',650,390,false,0,0,'Incensário de Coruja é um incensário em gesso que deixa o canto de meditação ou o altar mais bonito. Peça pequena, com 7 x 5 cm (altura x largura). Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Incensário de Coruja em gesso (7 x 5 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,11,200),
('animais','Corujinha Detalhada','corujinha-detalhada-15x09','15 x 09 cm','319','MC-319',1040,780,false,0,0,'Corujinha Detalhada em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça pequena, com 15 x 09 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Corujinha Detalhada em gesso (15 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,15,12,350),
('animais','Coruja Base Redonda P','coruja-base-redonda-p-26x19','26 x 19 cm','311','MC-311',1560,1300,false,0,0,'Coruja Base Redonda P em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 26 x 19 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja Base Redonda P em gesso (26 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,25,19,1600),
('animais','Coruja no Tronco Redondo','coruja-no-tronco-redondo-26x14','26 x 14 cm','323','MC-323',1560,1300,false,0,0,'Coruja no Tronco Redondo em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 26 x 14 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja no Tronco Redondo em gesso (26 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,20,16,950),
('animais','Coruja Detalhada M','coruja-detalhada-m-26x11','26 x 11 cm','313','MC-313',1560,1300,false,0,0,'Coruja Detalhada M em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 26 x 11 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja Detalhada M em gesso (26 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,17,14,650),
('animais','Coruja do Livro','coruja-do-livro-28x18','28 x 18 cm','312','MC-312',1950,1560,false,0,0,'Coruja do Livro em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 28 x 18 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja do Livro em gesso (28 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,24,19,1550),
('animais','Bem Vindo de Corujas','bem-vindo-de-corujas-14x19','14 x 19 cm','330','MC-330',1300,910,false,0,0,'Bem Vindo de Corujas em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 14 x 19 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bem Vindo de Corujas em gesso (14 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,20,16,700),
('animais','Coruja com Filhotes P','coruja-com-filhotes-p-26x18','26 x 18 cm','327','MC-327',1950,1560,false,0,0,'Coruja com Filhotes P em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 26 x 18 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Coruja com Filhotes P em gesso (26 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,24,19,1450),
('animais','Galinha Cofre','galinha-cofre-22x20','22 x 20 cm','382','MC-382',1300,910,false,0,0,'Galinha Cofre é um cofrinho em gesso que vira enfeite na estante e presente certeiro. Peça média, com 22 x 20 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Galinha Cofre em gesso (22 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,26,20,1500),
('animais','Galinha para Ovos','galinha-para-ovos-25x27','25 x 27 cm','356','MC-356',1300,910,false,0,0,'Galinha para Ovos em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 25 x 27 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Galinha para Ovos em gesso (25 x 27 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,31,24,2750),
('animais','Kit trio de Macacos','kit-trio-de-macacos-11x17','11 x 17 cm','303','MC-303',1300,910,false,0,0,'Kit trio de Macacos reúne peças em gesso pensadas para serem usadas juntas. Peça média, com 11 x 17 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kit trio de Macacos em gesso (11 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,17,14,450),
('animais','Gorila','gorila-29x19','29 x 19 cm','358','MC-358',1300,910,false,0,0,'Gorila em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 29 x 19 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gorila em gesso (29 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,25,19,1750),
('personagens','Louro José','louro-jose-26x28','26 x 28 cm','380','MC-380',1300,1040,false,0,0,'Louro José em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 26 x 28 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Louro José em gesso (26 x 28 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,32,24,3050),
('animais','Girafa','girafa-44x23','44 x 23 cm','325','MC-325',1950,1560,false,0,0,'Girafa em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 44 x 23 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Girafa em gesso (44 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,29,22,3750),
('animais','Cavalo Deitado','cavalo-deitado-32x32','32 x 32 cm','333','MC-333',2340,1950,false,0,0,'Cavalo Deitado em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 32 x 32 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cavalo Deitado em gesso (32 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,38,28,5200),
('animais','Cavalo Celado','cavalo-celado-25x25','25 x 25 cm','328','MC-328',1950,1560,false,0,0,'Cavalo Celado em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 25 x 25 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cavalo Celado em gesso (25 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,31,24,2550),
('animais','Cavalo Alasão','cavalo-alasao-38x30','38 x 30 cm','329','MC-329',2340,1950,false,0,0,'Cavalo Alasão em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 38 x 30 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cavalo Alasão em gesso (38 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,36,27,5400),
('animais','Cabeça de Cavalo','cabeca-de-cavalo-48x38','48 x 38 cm','334','MC-334',3250,2860,false,0,0,'Cabeça de Cavalo em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 48 x 38 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cabeça de Cavalo em gesso (48 x 38 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',54,44,33,10800),
('animais','Relógio de Parede Cavalo','relogio-de-parede-cavalo-59x33','59 x 33 cm','360','MC-360',3250,2860,false,0,0,'Relógio de Parede Cavalo em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 59 x 33 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Relógio de Parede Cavalo em gesso (59 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',65,39,9,2500),
('animais','Elefante com Crianças','elefante-com-criancas-17x21','17 x 21 cm','343','MC-343',1950,1560,false,0,0,'Elefante com Crianças em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 17 x 21 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante com Crianças em gesso (17 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,23,18,1100),
('animais','Elefante Abstrato','elefante-abstrato-25x20','25 x 20 cm','359','MC-359',1950,1560,false,0,0,'Elefante Abstrato em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 25 x 20 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Abstrato em gesso (25 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,26,20,1700),
('animais','Elefante GG','elefante-gg-45x50','45 x 50 cm','347','MC-347',4550,3900,false,0,0,'Elefante GG em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 45 x 50 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante GG em gesso (45 x 50 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,51,38,15750),
('animais','Elefante Fonte G','elefante-fonte-g-44x38','44 x 38 cm','398','MC-398',3250,2860,false,0,0,'Elefante Fonte G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 44 x 38 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Fonte G em gesso (44 x 38 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,44,33,9950),
('animais','Elefante Trabalhado M','elefante-trabalhado-m-33x29','33 x 29 cm','399','MC-399',3250,2860,false,0,0,'Elefante Trabalhado M em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 33 x 29 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Trabalhado M em gesso (33 x 29 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,35,26,4400),
('animais','Elefante Redondo','elefante-redondo-24x15','24 x 15 cm','354','MC-354',2440,1950,false,0,0,'Elefante Redondo em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 24 x 15 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Redondo em gesso (24 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,21,16,1000),
('animais','Elefante Coração','elefante-coracao-19x8','19 x 8 cm','353','MC-353',2440,1950,false,0,0,'Elefante Coração em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 19 x 8 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Coração em gesso (19 x 8 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',25,14,12,350),
('animais','Elefante Sentado M','elefante-sentado-m-35x22','35 x 22 cm','396','MC-396',2340,2080,false,0,0,'Elefante Sentado M em gesso, escultura de animal com detalhes bem trabalhados. Peça grande, com 35 x 22 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Sentado M em gesso (35 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,28,21,2750),
('animais','Elefante Sentado P','elefante-sentado-p-28x17','28 x 17 cm','395','MC-395',1950,1560,false,0,0,'Elefante Sentado P em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 28 x 17 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Sentado P em gesso (28 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,23,18,1400),
('animais','Elefante com Bola PP','elefante-com-bola-pp-11x10','11 x 10 cm','352','MC-352',1140,910,false,0,0,'Elefante com Bola PP em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça pequena, com 11 x 10 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante com Bola PP em gesso (11 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',17,16,13,300),
('animais','Elefante PP','elefante-pp-13x6','13 x 6 cm','351','MC-351',910,650,false,0,0,'Elefante PP em gesso, escultura de animal com detalhes bem trabalhados. Peça pequena, com 13 x 6 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante PP em gesso (13 x 6 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',19,12,12,250),
('animais','Elefante Indiano Trabalhado','elefante-indiano-trabalhado-16x21','16 x 21 cm','350','MC-350',1950,1560,false,0,0,'Elefante Indiano Trabalhado em gesso, escultura de animal com detalhes bem trabalhados. Peça média, com 16 x 21 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Indiano Trabalhado em gesso (16 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,22,17,950),
('animais','Elefante Indiano','elefante-indiano-16x21','16 x 21 cm','349','MC-349',1950,1560,false,0,0,'Elefante Indiano em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça média, com 16 x 21 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Elefante Indiano em gesso (16 x 21 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',27,22,17,950),
('animais','Leão G','leao-g-31x50','31 x 50 cm','348','MC-348',3900,3250,false,0,0,'Leão G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 31 x 50 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Leão G em gesso (31 x 50 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',56,37,28,7550),
('decoracao','Flor Porta Cigarro','flor-porta-cigarro-04x09','04 x 09 cm','793','MC-793',520,260,false,0,0,'Flor Porta Cigarro em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente. Peça pequena, com 04 x 09 cm (altura x largura). Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Flor Porta Cigarro em gesso (04 x 09 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',16,12,10,200),
('animais','Pantera G','pantera-g-90x43','90 x 43 cm','400','MC-400',19500,16900,false,0,0,'Pantera G em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 90 x 43 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pantera G em gesso (90 x 43 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',96,49,36,25750),
('animais','Pantera M','pantera-m-15x60','15 x 60 cm','405','MC-405',3900,3250,false,0,0,'Pantera M em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno. Peça grande, com 15 x 60 cm (altura x largura). Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pantera M em gesso (15 x 60 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,21,16,2200),
('cachorros-gatos','Gato Abstrato','gato-abstrato-38x10','38 x 10 cm','344','MC-344',1950,1560,false,0,0,'Gato Abstrato em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 38 x 10 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gato Abstrato em gesso (38 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',44,16,13,750),
('cachorros-gatos','Escultura Gato','escultura-gato-18x32','18 x 32 cm','361','MC-361',1950,1560,false,0,0,'Escultura Gato em gesso, para quem ama cachorros e gatos. Peça grande, com 18 x 32 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Escultura Gato em gesso (18 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,24,19,1750),
('cachorros-gatos','Kit 2 Gatos Pontudo','kit-2-gatos-pontudo-40x10','40 x 10 cm','341','MC-341',2080,1820,false,0,0,'Kit 2 Gatos Pontudo: kit de peças em gesso que combinam entre si. Peça grande, com 40 x 10 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kit 2 Gatos Pontudo em gesso (40 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,16,13,750),
('cachorros-gatos','Kit Trio de Gatos','kit-trio-de-gatos-26x23','26 x 23 cm','339','MC-339',2340,2080,false,0,0,'Kit Trio de Gatos: kit de peças em gesso que combinam entre si. Peça média, com 26 x 23 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kit Trio de Gatos em gesso (26 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,29,22,2250),
('cachorros-gatos','Gato Deitado','gato-deitado-17x32','17 x 32 cm','338','MC-338',1560,1300,false,0,0,'Gato Deitado em gesso, para quem ama cachorros e gatos. Peça grande, com 17 x 32 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gato Deitado em gesso (17 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,23,18,1550),
('cachorros-gatos','Gatinho','gatinho-13x20','13 x 20 cm','509','MC-509',1560,1300,false,0,0,'Gatinho em gesso, para quem ama cachorros e gatos. Peça média, com 13 x 20 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gatinho em gesso (13 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,19,15,650),
('cachorros-gatos','Miniatura Yorkshire','miniatura-yorkshire-15x11','15 x 11 cm','403','MC-403',1040,780,false,0,0,'Miniatura Yorkshire em gesso, para quem ama cachorros e gatos. Peça pequena, com 15 x 11 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Miniatura Yorkshire em gesso (15 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,17,14,400),
('cachorros-gatos','Miniatura Vila Lata','miniatura-vila-lata-14x11','14 x 11 cm','404','MC-404',1040,780,false,0,0,'Miniatura Vila Lata em gesso: escultura pet cheia de fofura e de detalhes. Peça pequena, com 14 x 11 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Miniatura Vila Lata em gesso (14 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',20,17,14,400),
('cachorros-gatos','Miniatura Pug','miniatura-pug-15x11','15 x 11 cm','402','MC-402',1040,780,false,0,0,'Miniatura Pug em gesso: escultura pet cheia de fofura e de detalhes. Peça pequena, com 15 x 11 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Miniatura Pug em gesso (15 x 11 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,17,14,400),
('cachorros-gatos','Miniatura Rottweiler','miniatura-rottweiler-15x10','15 x 10 cm','401','MC-401',1040,780,false,0,0,'Miniatura Rottweiler em gesso: escultura pet cheia de fofura e de detalhes. Peça pequena, com 15 x 10 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Miniatura Rottweiler em gesso (15 x 10 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',21,16,13,400),
('cachorros-gatos','Cachorro Labrador','cachorro-labrador-31x25','31 x 25 cm','307','MC-307',1560,1300,false,0,0,'Cachorro Labrador em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 31 x 25 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Labrador em gesso (31 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,31,24,3150),
('cachorros-gatos','Cachorro Shitzu','cachorro-shitzu-24x24','24 x 24 cm','301','MC-301',1300,1040,false,0,0,'Cachorro Shitzu em gesso, para quem ama cachorros e gatos. Peça média, com 24 x 24 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Shitzu em gesso (24 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',30,30,23,2250),
('cachorros-gatos','Beagle','beagle-29x33','29 x 33 cm','508','MC-508',1950,1560,false,0,0,'Beagle em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 29 x 33 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Beagle em gesso (29 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,35,26,4400),
('cachorros-gatos','Cachorro Pug Sentado','cachorro-pug-sentado-25x25','25 x 25 cm','309','MC-309',1300,1040,false,0,0,'Cachorro Pug Sentado em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 25 x 25 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Pug Sentado em gesso (25 x 25 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,31,24,2550),
('cachorros-gatos','Pug de Base','pug-de-base-25x18','25 x 18 cm','367','MC-367',1300,1040,false,0,0,'Pug de Base em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 25 x 18 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pug de Base em gesso (25 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,24,19,1400),
('cachorros-gatos','Cachorro Pug em pé','cachorro-pug-em-pe-27x30','27 x 30 cm','510','MC-510',1950,1560,false,0,0,'Cachorro Pug em pé em gesso, para quem ama cachorros e gatos. Peça média, com 27 x 30 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Pug em pé em gesso (27 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,33,25,3500),
('cachorros-gatos','Cachorro Vira Lata','cachorro-vira-lata-26x15','26 x 15 cm','310','MC-310',1300,1040,false,0,0,'Cachorro Vira Lata em gesso, para quem ama cachorros e gatos. Peça média, com 26 x 15 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Vira Lata em gesso (26 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,21,16,1050),
('cachorros-gatos','Cachorro Basset','cachorro-basset-34x44','34 x 44 cm','364','MC-364',2600,2340,false,0,0,'Cachorro Basset em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 34 x 44 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Basset em gesso (34 x 44 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',50,40,30,8000),
('cachorros-gatos','Cachorro Buldog P','cachorro-buldog-p-28x33','28 x 33 cm','297','MC-297',1300,1040,false,0,0,'Cachorro Buldog P em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 28 x 33 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Buldog P em gesso (28 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,34,26,4150),
('cachorros-gatos','Cachorro Buldog PP','cachorro-buldog-pp-22x20','22 x 20 cm','507','MC-507',1300,1040,false,0,0,'Cachorro Buldog PP em gesso, para quem ama cachorros e gatos. Peça média, com 22 x 20 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Buldog PP em gesso (22 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',28,26,20,1500),
('cachorros-gatos','Cachorro Poodle Sentado','cachorro-poodle-sentado-28x18','28 x 18 cm','394','MC-394',1560,1300,false,0,0,'Cachorro Poodle Sentado em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 28 x 18 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Poodle Sentado em gesso (28 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,24,19,1550),
('cachorros-gatos','Cachorro Poodle em pé','cachorro-poodle-em-pe-23x23','23 x 23 cm','302','MC-302',1300,1040,false,0,0,'Cachorro Poodle em pé em gesso, para quem ama cachorros e gatos. Peça média, com 23 x 23 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Poodle em pé em gesso (23 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',29,29,22,2000),
('cachorros-gatos','Cachorro Yorkshire G Femea','cachorro-yorkshire-g-femea-33x30','33 x 30 cm','511','MC-511',2340,2080,false,0,0,'Cachorro Yorkshire G Femea em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 33 x 30 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Yorkshire G Femea em gesso (33 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,36,27,4700),
('cachorros-gatos','Cachorra York Pontuda','cachorra-york-pontuda-31x20','31 x 20 cm','392','MC-392',1560,1300,false,0,0,'Cachorra York Pontuda em gesso, para quem ama cachorros e gatos. Peça grande, com 31 x 20 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorra York Pontuda em gesso (31 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,26,20,2050),
('cachorros-gatos','Cachorra York P','cachorra-york-p-25x22','25 x 22 cm','393','MC-393',1560,1300,false,0,0,'Cachorra York P em gesso, para quem ama cachorros e gatos. Peça média, com 25 x 22 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorra York P em gesso (25 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,28,21,2000),
('cachorros-gatos','Cachorro Lessie','cachorro-lessie-29x23','29 x 23 cm','391','MC-391',1560,1300,false,0,0,'Cachorro Lessie em gesso, para quem ama cachorros e gatos. Peça média, com 29 x 23 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Lessie em gesso (29 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,29,22,2500),
('cachorros-gatos','Cachorro Yorkshire','cachorro-yorkshire-26x22','26 x 22 cm','306','MC-306',1300,1040,false,0,0,'Cachorro Yorkshire em gesso: escultura pet cheia de fofura e de detalhes. Peça média, com 26 x 22 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Yorkshire em gesso (26 x 22 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,28,21,2100),
('cachorros-gatos','Cachorro Yorkshire G Macho','cachorro-yorkshire-g-macho-33x30','33 x 30 cm','308','MC-308',2340,2080,false,0,0,'Cachorro Yorkshire G Macho em gesso: escultura pet cheia de fofura e de detalhes. Peça grande, com 33 x 30 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Yorkshire G Macho em gesso (33 x 30 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,36,27,4700),
('cachorros-gatos','Cachorro Salsicha','cachorro-salsicha-26x33','26 x 33 cm','299','MC-299',1560,1300,false,0,0,'Cachorro Salsicha em gesso, para quem ama cachorros e gatos. Peça grande, com 26 x 33 cm (altura x largura). Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cachorro Salsicha em gesso (26 x 33 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,32,24,3600),
('personagens','Barril','barril-20x16','20 x 16 cm','463','MC-463',1300,910,false,0,0,'Barril em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 20 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Barril em gesso (20 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',26,22,17,950),
('personagens','Pantera Negra','pantera-negra-25x20','25 x 20 cm','419','MC-419',1300,910,false,5490,3840,'Pantera Negra em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 25 x 20 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pantera Negra em gesso (25 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,26,20,1700),
('personagens','Bart Simpson','bart-simpson-36x15','36 x 15 cm','452','MC-452',1300,910,false,0,0,'Bart Simpson em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 36 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bart Simpson em gesso (36 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,21,16,1400),
('personagens','Batman','batman-34x18','34 x 18 cm','407','MC-407',1300,910,false,0,0,'Batman em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 34 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Batman em gesso (34 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,24,19,1850),
('personagens','Bob Esponja','bob-esponja-27x17','27 x 17 cm','427','MC-427',1300,910,false,0,0,'Bob Esponja em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 27 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bob Esponja em gesso (27 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,23,18,1350),
('personagens','Ben 10','ben-10-35x14','35 x 14 cm','453','MC-453',1300,910,false,0,0,'Ben 10 em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 35 x 14 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ben 10 em gesso (35 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,20,16,1200),
('futebol','Bola Das Chuteiras P','bola-das-chuteiras-p-27x17','27 x 17 cm','432','MC-432',1300,910,false,0,0,'Bola Das Chuteiras P em gesso, para torcedores que levam o time para a decoração. Peça média, com 27 x 17 cm (altura x largura). Vai bem no escritório, no quarto, no bar de casa e na área do churrasco.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bola Das Chuteiras P em gesso (27 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,23,18,1350),
('futebol','Bola de Camisas','bola-de-camisas-32x20','32 x 20 cm','469','MC-469',1560,1300,false,0,0,'Bola de Camisas em gesso, para torcedores que levam o time para a decoração. Peça grande, com 32 x 20 cm (altura x largura). Vai bem no escritório, no quarto, no bar de casa e na área do churrasco.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bola de Camisas em gesso (32 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,26,20,2100),
('futebol','Bola Libertadores','bola-libertadores-33x20','33 x 20 cm','433','MC-433',1560,1300,false,0,0,'Bola Libertadores em gesso, para torcedores que levam o time para a decoração. Peça grande, com 33 x 20 cm (altura x largura). Vai bem no escritório, no quarto, no bar de casa e na área do churrasco.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Bola Libertadores em gesso (33 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,26,20,2200),
('personagens','Branca de Neve e os 7 Anões G','branca-de-neve-e-os-7-anoes-g-60x32','60 x 32 cm','442','MC-442',24700,24700,false,0,0,'Branca de Neve e os 7 Anões G em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 60 x 32 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Branca de Neve e os 7 Anões G em gesso (60 x 32 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',66,38,28,9600),
('personagens','Burro do Shrek','burro-do-shrek-33x26','33 x 26 cm','440','MC-440',1300,910,false,0,0,'Burro do Shrek em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 33 x 26 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Burro do Shrek em gesso (33 x 26 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,32,24,3600),
('personagens','Busto da Alerquina','busto-da-alerquina-27x18','27 x 18 cm','420','MC-420',1300,910,false,0,0,'Busto da Alerquina é um busto em gesso de linhas clássicas, muito usado em decoração e como modelo de desenho. Peça média, com 27 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto da Alerquina em gesso (27 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,24,19,1500),
('personagens','Busto Do Coringa','busto-do-coringa-26x18','26 x 18 cm','418','MC-418',1300,910,false,0,0,'Busto Do Coringa: busto em gesso com acabamento escultórico, peça de destaque para estante, mesa ou ateliê. Peça média, com 26 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Busto Do Coringa em gesso (26 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,24,19,1450),
('futebol','Camisa das Chuteiras','camisa-das-chuteiras-25x24','25 x 24 cm','435','MC-435',1300,910,false,0,0,'Camisa das Chuteiras em gesso, para torcedores que levam o time para a decoração. Peça média, com 25 x 24 cm (altura x largura). Vai bem no escritório, no quarto, no bar de casa e na área do churrasco.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Camisa das Chuteiras em gesso (25 x 24 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,30,23,2350),
('personagens','Capitão América','capitao-america-32x16','32 x 16 cm','409','MC-409',1300,910,false,0,0,'Capitão América em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 32 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Capitão América em gesso (32 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,22,17,1400),
('natal-datas','Caveira Halloween','caveira-halloween-17x15','17 x 15 cm','497','MC-497',1300,1040,false,0,0,'Caveira Halloween em gesso, peça para deixar a casa no clima da data. Peça média, com 17 x 15 cm (altura x largura). Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Caveira Halloween em gesso (17 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,21,16,750),
('personagens','Cascão','cascao-31x15','31 x 15 cm','458','MC-458',1300,910,false,0,0,'Cascão em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 31 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cascão em gesso (31 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,21,16,1200),
('personagens','Cebolinha','cebolinha-31x15','31 x 15 cm','459','MC-459',1300,910,false,0,0,'Cebolinha em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 31 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Cebolinha em gesso (31 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,21,16,1200),
('personagens','Chaves com Barril','chaves-com-barril-33x15','33 x 15 cm','447','MC-447',1300,910,false,0,0,'Chaves com Barril em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 33 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Chaves com Barril em gesso (33 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,21,16,1300),
('personagens','Chaves em Pé','chaves-em-pe-39x12','39 x 12 cm','436','MC-436',1300,910,false,0,0,'Chaves em Pé em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 39 x 12 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Chaves em Pé em gesso (39 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,18,14,1000),
('personagens','Chiquinha M','chiquinha-m-36x17','36 x 17 cm','439','MC-439',1300,910,false,0,0,'Chiquinha M em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 36 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Chiquinha M em gesso (36 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',42,23,18,1750),
('personagens','Chiquinha P','chiquinha-p-41x18','41 x 18 cm','434','MC-434',1300,910,false,0,0,'Chiquinha P em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 41 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Chiquinha P em gesso (41 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',47,24,19,2200),
('personagens','Fiona','fiona-39x17','39 x 17 cm','445','MC-445',1300,910,false,0,0,'Fiona em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 39 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Fiona em gesso (39 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',45,23,18,1900),
('personagens','Galinha Pintadinha G','galinha-pintadinha-g-35x17','35 x 17 cm','466','MC-466',1300,1040,false,0,0,'Galinha Pintadinha G em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 35 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Galinha Pintadinha G em gesso (35 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,23,18,1700),
('personagens','Gata Marie Cofre','gata-marie-cofre-27x14','27 x 14 cm','464','MC-464',1300,910,false,0,0,'Gata Marie Cofre é um cofrinho em gesso que vira enfeite na estante e presente certeiro. Peça média, com 27 x 14 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gata Marie Cofre em gesso (27 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,20,16,950),
('personagens','Galinha Pintadinha P','galinha-pintadinha-p-27x15','27 x 15 cm','448','MC-448',1300,910,false,0,0,'Galinha Pintadinha P em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 27 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Galinha Pintadinha P em gesso (27 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,21,16,1100),
('personagens','Gata Marie de Laço','gata-marie-de-laco-30x16','30 x 16 cm','421','MC-421',1300,910,false,0,0,'Gata Marie de Laço em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 30 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gata Marie de Laço em gesso (30 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,22,17,1350),
('personagens','Gato de Botas','gato-de-botas-43x14','43 x 14 cm','441','MC-441',1300,910,false,0,0,'Gato de Botas em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 43 x 14 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gato de Botas em gesso (43 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,20,16,1450),
('personagens','Gato Tom','gato-tom-30x17','30 x 17 cm','426','MC-426',1300,910,false,0,0,'Gato Tom em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 30 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Gato Tom em gesso (30 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,23,18,1500),
('personagens','Hello Kitty','hello-kitty-29x18','29 x 18 cm','454','MC-454',1300,910,false,0,0,'Hello Kitty reúne peças em gesso pensadas para serem usadas juntas. Peça média, com 29 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Hello Kitty em gesso (29 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,24,19,1600),
('personagens','Homem Aranha Cofre','homem-aranha-cofre-31x18','31 x 18 cm','415','MC-415',1300,910,false,0,0,'Homem Aranha Cofre é um cofrinho em gesso que vira enfeite na estante e presente certeiro. Peça grande, com 31 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Homem Aranha Cofre em gesso (31 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,24,19,1700),
('personagens','Homem Aranha em Pé','homem-aranha-em-pe-43x16','43 x 16 cm','410','MC-410',1560,1300,false,0,0,'Homem Aranha em Pé em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 43 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Homem Aranha em Pé em gesso (43 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',49,22,17,1850),
('personagens','Hulk Cofre','hulk-cofre-30x18','30 x 18 cm','414','MC-414',1300,910,false,0,0,'Hulk Cofre: cofrinho de gesso, decorativo e útil ao mesmo tempo. Peça média, com 30 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Hulk Cofre em gesso (30 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,24,19,1650),
('personagens','Hulk P','hulk-p-31x17','31 x 17 cm','422','MC-422',1560,1300,false,0,0,'Hulk P em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 31 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Hulk P em gesso (31 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,23,18,1500),
('personagens','Kiko','kiko-40x17','40 x 17 cm','438','MC-438',1300,910,false,0,0,'Kiko em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 40 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kiko em gesso (40 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',46,23,18,1950),
('personagens','Kratos','kratos-27x20','27 x 20 cm','417','MC-417',1300,910,false,0,0,'Kratos em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 27 x 20 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Kratos em gesso (27 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',33,26,20,1800),
('personagens','Luva do Thanos','luva-do-thanos-28x12','28 x 12 cm','450','MC-450',1300,910,false,0,0,'Luva do Thanos em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 28 x 12 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Luva do Thanos em gesso (28 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,18,14,750),
('personagens','Mickey','mickey-30x19','30 x 19 cm','462','MC-462',1300,910,false,0,0,'Mickey em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 30 x 19 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mickey em gesso (30 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,25,19,1800),
('personagens','Minions','minions-31x12','31 x 12 cm','465','MC-465',1300,910,false,0,0,'Minions em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 31 x 12 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Minions em gesso (31 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,18,14,850),
('personagens','Minnie','minnie-30x19','30 x 19 cm','428','MC-428',1300,910,false,0,0,'Minnie em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 30 x 19 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Minnie em gesso (30 x 19 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,25,19,1800),
('personagens','Mônica','monica-30x15','30 x 15 cm','460','MC-460',1300,910,false,0,0,'Mônica em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça média, com 30 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mônica em gesso (30 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,21,16,1200),
('personagens','Moranguinho','moranguinho-35x15','35 x 15 cm','457','MC-457',1300,910,false,0,0,'Moranguinho em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 35 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Moranguinho em gesso (35 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,21,16,1350),
('personagens','Mulher Maravilha','mulher-maravilha-32x18','32 x 18 cm','406','MC-406',1300,910,false,0,0,'Mulher Maravilha em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 32 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Mulher Maravilha em gesso (32 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',38,24,19,1750),
('personagens','Olaf da Frozen','olaf-da-frozen-34x12','34 x 12 cm','446','MC-446',1300,910,false,0,0,'Olaf da Frozen em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 34 x 12 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Olaf da Frozen em gesso (34 x 12 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,18,14,900),
('personagens','Peppa Pig P','peppa-pig-p-28x17','28 x 17 cm','455','MC-455',1300,910,false,0,0,'Peppa Pig P em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 28 x 17 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Peppa Pig P em gesso (28 x 17 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,23,18,1400),
('personagens','Pica Pau M','pica-pau-m-42x16','42 x 16 cm','451','MC-451',1300,910,false,0,0,'Pica Pau M em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 42 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pica Pau M em gesso (42 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,22,17,1800),
('personagens','Pica Pau P','pica-pau-p-41x14','41 x 14 cm','449','MC-449',1300,910,false,0,0,'Pica Pau P em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 41 x 14 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pica Pau P em gesso (41 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',47,20,16,1400),
('personagens','Pinguin','pinguin-35x15','35 x 15 cm','467','MC-467',1300,910,false,0,0,'Pinguin em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 35 x 15 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pinguin em gesso (35 x 15 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',41,21,16,1350),
('personagens','Piu Piu','piu-piu-29x13','29 x 13 cm','456','MC-456',1300,910,false,0,0,'Piu Piu em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 29 x 13 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Piu Piu em gesso (29 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',35,19,15,900),
('personagens','Pucca','pucca-26x20','26 x 20 cm','425','MC-425',1300,910,false,0,0,'Pucca em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 26 x 20 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Pucca em gesso (26 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',32,26,20,1750),
('personagens','Quadro Mickey','quadro-mickey-33x20','33 x 20 cm','431','MC-431',1040,780,false,0,0,'Quadro Mickey: quadro em relevo de gesso, feito para ir direto na parede. Peça grande, com 33 x 20 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Mickey em gesso (33 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,26,9,950),
('personagens','Quadro Minnie','quadro-minnie-30x20','30 x 20 cm','430','MC-430',1040,780,false,0,0,'Quadro Minnie é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura. Peça média, com 30 x 20 cm (altura x largura). Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Quadro Minnie em gesso (30 x 20 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',36,26,9,850),
('personagens','Scooby Doo G','scooby-doo-g-47x37','47 x 37 cm','541','MC-541',2470,1950,false,0,0,'Scooby Doo G em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 47 x 37 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Scooby Doo G em gesso (47 x 37 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',53,43,32,10050),
('personagens','Scooby Doo P','scooby-doo-p-31x31','31 x 31 cm','429','MC-429',1300,910,false,0,0,'Scooby Doo P em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 31 x 31 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Scooby Doo P em gesso (31 x 31 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',37,37,28,4750),
('personagens','Seu Madruga','seu-madruga-42x13','42 x 13 cm','437','MC-437',1300,910,false,0,0,'Seu Madruga em gesso, personagem querido para decorar o quarto, a estante ou a festa. Peça grande, com 42 x 13 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Seu Madruga em gesso (42 x 13 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',48,19,15,1250),
('personagens','Superman','superman-33x18','33 x 18 cm','408','MC-408',1300,910,false,0,0,'Superman em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 33 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Superman em gesso (33 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',39,24,19,1800),
('personagens','Shrek','shrek-34x18','34 x 18 cm','444','MC-444',1300,910,false,0,0,'Shrek em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça grande, com 34 x 18 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Shrek em gesso (34 x 18 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',40,24,19,1850),
('personagens','Thanos','thanos-25x23','25 x 23 cm','411','MC-411',1620,1300,false,0,0,'Thanos em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 25 x 23 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Thanos em gesso (25 x 23 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',31,29,22,2200),
('personagens','Stitch','stitch-17x14','17 x 14 cm','499','MC-499',910,650,false,0,0,'Stitch em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 17 x 14 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Stitch em gesso (17 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',23,20,16,650),
('personagens','Ursinho Pooh','ursinho-pooh-28x16','28 x 16 cm','461','MC-461',1300,910,false,0,0,'Ursinho Pooh em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 28 x 16 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Ursinho Pooh em gesso (28 x 16 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,22,17,1250),
('personagens','Wolverine','wolverine-28x14','28 x 14 cm','416','MC-416',1300,910,false,0,0,'Wolverine em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores. Peça média, com 28 x 14 cm (altura x largura). Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.

Vai crua, em gesso branco liso, pronta para receber a sua pintura. Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.

Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.

Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.

Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.','Wolverine em gesso (28 x 14 cm), crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.',34,20,16,1000);

insert into public.products (category_id, name, slug, description, images, featured, reference, dimensions, seo_title, seo_description)
select c.id, t.name, t.slug,
  t.description,
  array['/produtos/' || t.slug || '.webp'], t.launch, t.ref, t.dims,
  t.name || coalesce(' ' || t.dims, '') || ' em gesso | Molde & Cor',
  t.seo_description
from _cat t join public.categories c on c.slug = t.cat
on conflict (slug) do update set category_id = excluded.category_id, name = excluded.name, images = excluded.images,
  featured = excluded.featured, reference = excluded.reference, dimensions = excluded.dimensions,
  description = excluded.description, seo_title = excluded.seo_title, seo_description = excluded.seo_description, active = true;

insert into public.product_variants (product_id, sku, name, attributes, retail_price_cents, weight_grams, length_cm, width_cm, height_cm)
select p.id, t.sku, 'Crua, para pintar', '{"acabamento":"Cru"}', t.retail, t.weight_g, t.box_length, t.box_width, t.box_height
from _cat t join public.products p on p.slug = t.slug
on conflict (sku) do update set retail_price_cents = excluded.retail_price_cents, weight_grams = excluded.weight_grams,
  length_cm = excluded.length_cm, width_cm = excluded.width_cm, height_cm = excluded.height_cm;

-- Opção pintada à mão (só nas peças escolhidas)
insert into public.product_variants (product_id, sku, name, attributes, retail_price_cents, weight_grams, length_cm, width_cm, height_cm, sort_order)
select p.id, t.sku || '-PINT', 'Pintada à mão', '{"acabamento":"Pintada"}', t.painted, t.weight_g, t.box_length, t.box_width, t.box_height, 1
from _cat t join public.products p on p.slug = t.slug
where t.painted > 0
on conflict (sku) do update set retail_price_cents = excluded.retail_price_cents, weight_grams = excluded.weight_grams,
  length_cm = excluded.length_cm, width_cm = excluded.width_cm, height_cm = excluded.height_cm;
update public.products p set production_days = 7
from _cat t where p.slug = t.slug and t.painted > 0;

insert into public.wholesale_prices (variant_id, min_qty, unit_price_cents)
select v.id, 1, t.wholesale
from _cat t join public.product_variants v on v.sku = t.sku
on conflict (variant_id, min_qty) do update set unit_price_cents = excluded.unit_price_cents;

insert into public.wholesale_prices (variant_id, min_qty, unit_price_cents)
select v.id, 1, t.painted_wholesale
from _cat t join public.product_variants v on v.sku = t.sku || '-PINT'
where t.painted > 0
on conflict (variant_id, min_qty) do update set unit_price_cents = excluded.unit_price_cents;

delete from public.banners;
insert into public.banners (title, subtitle, cta_label, cta_href, side_image_url, theme, sort_order) values
  ('Do gesso cru à peça pintada', 'Peças feitas na nossa fábrica em São Paulo. Compre cru para pintar e revender, ou pintado para decorar.', 'Ver catálogo', '/produtos/', '/produtos/nossa-senhora-de-nazare-28x17.webp', 'linho', 1),
  ('Atacado a partir de R$ 300', 'Misture modelos e tamanhos no mesmo pedido. Preço de fábrica para lojas, artesãos e revendedores.', 'Quero revender', '/revenda/', '/produtos/pantera-correndo-p-10x36.webp', 'rosa', 2),
  ('Imagens religiosas e esotéricas', 'Santos, deusas, ciganas e orixás em vários tamanhos, prontos para pintar.', 'Ver religiões', '/produtos/?categoria=religioes', '/produtos/cigana-43x18.webp', 'azul', 3);
drop table if exists _cat;
