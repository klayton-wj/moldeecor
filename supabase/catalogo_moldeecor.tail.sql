;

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
