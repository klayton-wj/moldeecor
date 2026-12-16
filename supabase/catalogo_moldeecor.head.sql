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

-- {{CATEGORIAS}}

drop table if exists _cat;
create temp table _cat (cat text, name text, slug text, dims text, ref text, sku text, retail int, wholesale int, launch boolean, painted int, painted_wholesale int, description text, seo_description text, seo_title text,
  box_length int, box_width int, box_height int, weight_g int);
insert into _cat values
