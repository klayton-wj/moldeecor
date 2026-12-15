-- =============================================================================
-- Molde & Cor (antiga Central do Gesso) — catálogo inicial
-- Fonte: centraldogessoartesanatos.com.br (nomes, medidas e preços de dez/2026).
-- Rode DEPOIS das migrations e do seed.sql. Desativa os produtos de exemplo do seed.
-- Sem fotos: envie as fotos de cada peça pelo Painel > Produtos.
-- Confira os preços com a fábrica antes de abrir as vendas.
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

do $$
declare
  p uuid;
  r record;
begin
  for r in select * from (values
    ('religioes', 'Nossa Senhora de Nazaré', 'nossa-senhora-de-nazare', '28 x 17 cm', 'MC-NSN-28', 1000, 'nossa senhora,imagem religiosa,santa'),
    ('religioes', 'Deusa Hécate', 'deusa-hecate', '22 x 10 cm', 'MC-HEC-22', 800, 'hécate,deusa,esotérico'),
    ('animais', 'Pantera P', 'pantera-p', '25 x 17 cm', 'MC-PAN-25', 1000, 'pantera,animal,decoração'),
    ('animais', 'Pantera Correndo P', 'pantera-correndo-p', '10 x 36 cm', 'MC-PCR-36', 1500, 'pantera,animal,decoração'),
    ('etnias', 'Cigana', 'cigana', '43 x 18 cm', 'MC-CIG-43', 1200, 'cigana,esotérico,imagem')
  ) as t(cat, name, slug, dims, sku, price, tags)
  loop
    insert into public.products (category_id, name, slug, description, images, featured, dimensions, seo_title, seo_description, tags)
    values ((select id from public.categories where slug = r.cat), r.name, r.slug,
      format(E'%s em gesso, feita na nossa fábrica em São Paulo.\n\nVai crua, pronta para pintar. Quer pintada? Combine as cores pelo WhatsApp. Medidas: %s.', r.name, r.dims),
      array[]::text[], true, r.dims,
      format('%s em gesso %s | Molde & Cor', r.name, r.dims),
      format('%s em gesso cru para pintar, %s. Direto da fábrica Molde & Cor em São Paulo. Atacado a partir de R$ 300.', r.name, r.dims),
      string_to_array(r.tags, ','))
    on conflict (slug) do update set active = true, featured = true
    returning id into p;
    insert into public.product_variants (product_id, sku, name, attributes, retail_price_cents, weight_grams)
    values (p, r.sku, 'Crua, para pintar', '{"acabamento":"Cru"}', r.price, 800)
    on conflict (sku) do nothing;
  end loop;
end $$;

delete from public.banners;
insert into public.banners (title, subtitle, cta_label, cta_href, side_image_url, theme, sort_order) values
  ('Do gesso cru à peça pintada', 'Peças feitas na nossa fábrica em São Paulo. Compre cru para pintar e revender, ou pintado para decorar.', 'Ver catálogo', '/produtos/', '/logo-moldeecor.svg', 'linho', 1),
  ('Atacado a partir de R$ 300', 'Misture modelos e tamanhos no mesmo pedido. Preço de fábrica para lojas, artesãos e revendedores.', 'Quero revender', '/revenda/', '/logo-moldeecor.svg', 'rosa', 2),
  ('Imagens religiosas e esotéricas', 'Santos, deusas, ciganas e orixás em vários tamanhos, prontos para pintar.', 'Ver religiões', '/produtos/?categoria=religioes', '/logo-moldeecor.svg', 'azul', 3);
