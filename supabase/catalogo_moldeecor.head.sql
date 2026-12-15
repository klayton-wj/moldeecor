-- =============================================================================
-- Molde & Cor (antiga Central do Gesso) — catálogo completo
-- GERADO por scripts/montar-catalogo.py a partir do site antigo (centraldogessoartesanatos.com.br).
-- Não edite à mão: rode o script de novo. Preços = preços do site antigo + 30%.
--   Varejo  = preço "Varejo" antigo x 1,30  (sem varejo no site antigo: atacado x 1,25 x 1,30)
--   Atacado = preço "Atacado" antigo x 1,30 (tabela wholesale_prices, só revendedor aprovado vê)
-- Fotos em public/produtos/<slug>.webp (servidas pelo próprio site).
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

update public.categories set active = false
where slug not in ('religioes', 'animais', 'etnias', 'animados', 'vasos-e-colunas', 'diversificado');

insert into public.categories (name, slug, sort_order) values
  ('Religiões', 'religioes', 1),
  ('Animais', 'animais', 2),
  ('Etnias', 'etnias', 3),
  ('Animados', 'animados', 4),
  ('Vasos e Colunas', 'vasos-e-colunas', 5),
  ('Diversificado', 'diversificado', 6)
on conflict (slug) do update set name = excluded.name, sort_order = excluded.sort_order, active = true;

drop table if exists _cat;
create temp table _cat (cat text, name text, slug text, dims text, ref text, sku text, retail int, wholesale int, launch boolean, painted int, painted_wholesale int);
insert into _cat values
