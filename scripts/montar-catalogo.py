# Lê data/catalogo-antigo.json (baixado do site antigo) e gera data/catalogo.json limpo,
# com os preços +30% (pedido do dono: mesmos produtos, 30% a mais).
import json, re, html, unicodedata, collections

AUMENTO = 1.30
ps = json.load(open('data/catalogo-antigo.json'))['products']

def slugify(s):
    s = unicodedata.normalize('NFKD', s).encode('ascii', 'ignore').decode().lower()
    return re.sub(r'[^a-z0-9]+', '-', s).strip('-')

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
    base = slugify(n + (' ' + dims.replace(' cm', '').replace(' ', '') if dims else ''))
    seen[base] += 1
    slug = base if seen[base] == 1 else f"{base}-{ref or seen[base]}"
    out.append(dict(old_id=p['id'], name=n, dims=dims, ref=ref, slug=slug, category=cat,
                    old_wholesale=atac, old_retail=varejo,
                    wholesale_cents=round(atac * AUMENTO), retail_cents=round(varejo * AUMENTO),
                    launch='lancamentos' in cats, images_src=list(dict.fromkeys(p['images'])), old_url=p['url']))
json.dump(out, open('data/catalogo.json', 'w'), ensure_ascii=False, indent=0)
print(len(out), 'produtos;', sum(1 for o in out if not o['ref']), 'sem referência')
