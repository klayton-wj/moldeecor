# Caixa e peso ESTIMADOS de cada peça já embalada (para cotar o frete nos Correios).
# Base: medidas do cadastro (altura x largura). A profundidade não existe no cadastro, então é estimada.
# O dono deve pesar e medir as peças mais vendidas e corrigir no painel (Produtos > variação).
import re, unicodedata

PLANAS = ('quadro', 'mandala', 'mascara', 'moldura', 'relogio')  # peças de parede, finas
FOLGA_CM = 6          # plástico bolha + papelão, somando os dois lados
PESO_EMBALAGEM_G = 120
DENSIDADE_CHEIA = 0.22   # g por cm³ da caixa da peça (gesso ~1,1 g/cm³ ocupando ~20% do volume)
DENSIDADE_PLANA = 1.2    # g por cm² de frente nas peças de parede

def _norm(s):
    return unicodedata.normalize('NFKD', s).encode('ascii', 'ignore').decode().lower()

def estimar(nome, dims):
    """Devolve (comprimento, largura, altura em cm; peso em g) da caixa, dentro dos limites dos Correios."""
    nums = [float(x.replace(',', '.')) for x in re.findall(r'\d+(?:[.,]\d+)?', dims or '')]
    if len(nums) < 2:
        nums = [20.0, 12.0]
    alt, larg = nums[0], nums[1]
    plana = any(_norm(nome).startswith(p) or f' {p}' in _norm(nome) for p in PLANAS)
    prof = nums[2] if len(nums) > 2 else (3.0 if plana else max(6.0, min(alt, larg) * 0.7))
    lados = sorted([alt + FOLGA_CM, larg + FOLGA_CM, prof + FOLGA_CM], reverse=True)
    comp, lar, alt_cx = lados
    # Correios: comprimento >= 15, largura >= 10, altura >= 1 (cm)
    comp, lar, alt_cx = max(comp, 16), max(lar, 11), max(alt_cx, 2)
    if plana:
        peso = alt * larg * DENSIDADE_PLANA
    else:
        peso = alt * larg * prof * DENSIDADE_CHEIA
    peso = max(200, int(-(-(peso + PESO_EMBALAGEM_G) // 50) * 50))  # arredonda para cima de 50 em 50 g
    return round(comp), round(lar), round(alt_cx), min(peso, 30000)
