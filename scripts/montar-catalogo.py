# Lê data/catalogo-antigo.json (baixado do site antigo) e gera data/catalogo.json limpo,
# com os preços +30% (pedido do dono: mesmos produtos, 30% a mais).
import json, re, html, unicodedata, collections, sys, os
sys.path.insert(0, os.path.dirname(__file__))
from secoes import SECOES, secao
from descricoes import descrever, seo, titulo, FIXOS
from embalagem import estimar

AUMENTO = 1.30
ps = json.load(open('data/catalogo-antigo.json'))['products']

def slugify(s):
    s = unicodedata.normalize('NFKD', s).encode('ascii', 'ignore').decode().lower()
    return re.sub(r'[^a-z0-9]+', '-', s).strip('-')

def dez(c):
    """Arredonda para os 10 centavos mais próximos (R$ 9,75 -> R$ 9,80)."""
    return int(round(c / 10.0)) * 10

def money(s):
    return round(float(s.replace('.', '').replace(',', '.')) * 100)

PRI = ['vasos-e-colunas', 'animais', 'animados', 'etnias', 'religioes', 'diversificados']
out, seen = [], collections.Counter()
for p in ps:
    n = html.unescape(p['name']).replace('×', 'x').replace('\xa0', ' ').strip()
    ref = None
    m = re.search(r'(?<![a-z])re[f]?\.?\s*(\d{2,4})(?!\d)', n, re.I)
    if m: ref = m.group(1); n = n[:m.start()] + ' ' + n[m.end():]
    dims = None
    m = re.search(r'(\d+(?:[.,]\d+)?)\s*x\s*(\d+(?:[.,]\d+)?)(?:\s*x\s*(\d+(?:[.,]\d+)?))?\s*(cm)?', n, re.I)
    if m: dims = ' x '.join(g for g in m.groups()[:3] if g) + ' cm'; n = n[:m.start()] + ' ' + n[m.end():]
    n = re.sub(r'\bVarejo\b', '', n, flags=re.I)
    n = re.sub(r'\s+', ' ', n).strip(' -–.')
    d = html.unescape(p['description'])
    at = re.search(r'Atacado:\s*</strong>\s*R\$\s*([\d.,]+)', d)
    va = re.search(r'Varejo:\s*</strong>\s*R\$\s*([\d.,]+)', d)
    atac = money(at.group(1)) if at else p['price_cents']
    varejo = money(va.group(1)) if va else None
    if not varejo or varejo < atac or varejo > 2 * atac:  # dado faltando ou trocado no site antigo
        varejo = round(atac * 1.25)
    cats = [c['slug'] for c in p['categories']]
    cat = next((c for c in PRI if c in cats), 'diversificados')
    # O site antigo misturava as seções: cada peça vai para a sua pelo nome (scripts/secoes.py)
    cat = secao(n, cat)
    base = slugify(n + (' ' + dims.replace(' cm', '').replace(' ', '') if dims else ''))
    seen[base] += 1
    slug = base if seen[base] == 1 else f"{base}-{ref or seen[base]}"
    out.append(dict(old_id=p['id'], name=n, dims=dims, ref=ref, slug=slug, category=cat,
                    old_wholesale=atac, old_retail=varejo,
                    wholesale_cents=dez(atac * AUMENTO), retail_cents=dez(varejo * AUMENTO),
                    launch='lancamentos' in cats, images_src=list(dict.fromkeys(p['images'])), old_url=p['url']))
json.dump(out, open('data/catalogo.json', 'w'), ensure_ascii=False, indent=0)
print(len(out), 'produtos;', sum(1 for o in out if not o['ref']), 'sem referência')

# ---- Peças que também saem pintadas à mão (escolhidas em data/pintadas.json) ----
# Preço por tamanho (maior medida), com base em lojas online de gesso pintado (dez/2026):
# 20 cm ~ R$ 42-60, 25 cm ~ R$ 48-55, 30 cm ~ R$ 70-80, 40 cm ~ R$ 150-160.
# Nunca menos que 4x o preço da peça crua. Atacado da pintada = 70% do varejo da pintada.
PINTADAS = set(json.load(open('data/pintadas.json')))
FAIXAS = [(18, 3490), (22, 4490), (27, 5490), (33, 7990), (39, 9990), (46, 14990), (999, 19990)]
def preco_pintada(o):
    if o['slug'] not in PINTADAS or not o['dims']:
        return 0
    size = max(float(x.replace(',', '.')) for x in o['dims'].replace(' cm', '').split(' x '))
    preco = next(v for lim, v in FAIXAS if size <= lim)
    minimo = o['retail_cents'] * 4
    while preco < minimo:
        preco += 1000
    return preco
for o in out:
    o['painted_cents'] = preco_pintada(o)
    o['painted_wholesale_cents'] = dez(o['painted_cents'] * 0.7) if o['painted_cents'] else 0
json.dump(out, open('data/catalogo.json', 'w'), ensure_ascii=False, indent=0)
print(sum(1 for o in out if o['painted_cents']), 'peças com opção pintada')

# ---- Saídas para o site ----

# 1) Catálogo de reserva do site (usado enquanto o banco não está ligado): lista compacta
compact = [[o['slug'], o['name'], o['dims'] or '', o['ref'] or '', o['category'], o['retail_cents'], 1 if o['launch'] else 0, o['painted_cents']] for o in out]
json.dump(compact, open('src/lib/catalogo-demo.json', 'w'), ensure_ascii=False, separators=(',', ':'))
for o in out:
    o['description'] = descrever(o['name'], o['category'], o['dims'], o['ref'], o['painted_cents'] > 0)
    o['seo_description'] = seo(o['name'], o['category'], o['dims'])
# Só o primeiro parágrafo (o que muda de peça para peça) vai para o site, num arquivo que só a página
# da peça carrega; os parágrafos fixos vão em src/lib/descricao-fixa.json (usados por src/lib/describe.ts).
json.dump({o['slug']: o['description'].split('\n\n')[0] for o in out}, open('src/lib/catalogo-descricoes.json', 'w'), ensure_ascii=False, separators=(',', ':'))
json.dump(FIXOS, open('src/lib/descricao-fixa.json', 'w'), ensure_ascii=False, indent=1)
json.dump([[slug, nome, ordem] for slug, nome, ordem in SECOES], open('src/lib/secoes.json', 'w'), ensure_ascii=False)

# 2) SQL para o Supabase (todas as peças, preço de varejo e de atacado)
def q(s): return "'" + str(s).replace("'", "''") + "'" if s is not None else 'null'
rows = []
for o in out:
    cat = o['category']
    rows.append(f"({q(cat)},{q(o['name'])},{q(o['slug'])},{q(o['dims'])},{q(o['ref'])},{q('MC-' + (o['ref'] or o['slug'][:20].upper()))},{o['retail_cents']},{o['wholesale_cents']},{'true' if o['launch'] else 'false'},{o['painted_cents']},{o['painted_wholesale_cents']},{q(o['description'])},{q(o['seo_description'])},{q(titulo(o['name'], o['dims']))},{','.join(str(x) for x in estimar(o['name'], o['dims']))})")
slugs = ", ".join(q(x[0]) for x in SECOES)
cats_sql = (f"-- Seções da loja (scripts/secoes.py). As antigas saem da vitrine.\n"
            f"update public.categories set active = false where slug not in ({slugs});\n\n"
            "insert into public.categories (name, slug, sort_order) values\n"
            + ",\n".join(f"  ({q(nome)}, {q(slug)}, {ordem})" for slug, nome, ordem in SECOES)
            + "\non conflict (slug) do update set name = excluded.name, sort_order = excluded.sort_order, active = true;")
sql = open('supabase/catalogo_moldeecor.head.sql').read().replace('-- {{CATEGORIAS}}', cats_sql) + ",\n".join(rows) + open('supabase/catalogo_moldeecor.tail.sql').read()
open('supabase/catalogo_moldeecor.sql', 'w').write(sql)
print('catalogo-demo.json e catalogo_moldeecor.sql gerados')
