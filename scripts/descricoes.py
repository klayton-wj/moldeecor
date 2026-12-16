# Descrição de cada peça, montada a partir do nome, da seção, das medidas e do acabamento.
# Só diz o que é verdade para todas as peças da fábrica: gesso cru, feito em São Paulo, medidas do
# cadastro, opção pintada quando existe. Nada de material, peso ou uso que não dá para garantir.
import hashlib, re, unicodedata

def _norm(s):
    return unicodedata.normalize('NFKD', s).encode('ascii', 'ignore').decode().lower()

def _pick(slug, options):
    """Escolhe sempre a mesma variação para a mesma peça (texto estável entre gerações)."""
    h = int(hashlib.md5(slug.encode()).hexdigest(), 16)
    return options[h % len(options)]

def _porte(dims):
    if not dims:
        return None
    nums = [float(x.replace(',', '.')) for x in re.findall(r'\d+(?:[.,]\d+)?', dims)]
    m = max(nums)
    return 'pequena' if m <= 15 else 'média' if m <= 30 else 'grande'

# Tipo da peça pelo nome: muda o jeito de apresentar e o uso sugerido
def _tipo(nome):
    n = _norm(nome)
    for chave, tipo in [('quadro', 'quadro'), ('mandala', 'mandala'), ('mascara', 'mascara'), ('cofre', 'cofre'),
                        ('incensario', 'incensario'), ('insensario', 'incensario'), ('castical', 'castical'),
                        ('peanha', 'peanha'), ('pedestal', 'pedestal'), ('coluna', 'coluna'), ('vasinho', 'vaso'),
                        ('vaso', 'vaso'), ('centro de mesa', 'centro'), ('fruteira', 'centro'), ('busto', 'busto'),
                        ('kit', 'kit'), ('presepio', 'presepio')]:
        if re.search(r'\b' + chave, n):
            return tipo
    return 'imagem'

ABERTURA = {
    'quadro': ['{nome}: quadro em relevo de gesso, feito para ir direto na parede.',
               '{nome} é um quadro em relevo de gesso, com detalhes marcados que ganham vida na pintura.'],
    'mandala': ['{nome}: mandala em relevo de gesso para parede, com desenho simétrico e cheio de detalhes.',
                '{nome} é uma mandala de parede em gesso, em relevo, que fica linda com pintura e um toque de dourado.'],
    'mascara': ['{nome}: máscara decorativa de gesso para parede, com traços marcantes.',
                '{nome} é uma máscara de parede em gesso, ótima para compor painéis e paredes de destaque.'],
    'cofre': ['{nome}: cofrinho de gesso, decorativo e útil ao mesmo tempo.',
              '{nome} é um cofrinho em gesso que vira enfeite na estante e presente certeiro.'],
    'incensario': ['{nome}: incensário de gesso para apoiar o incenso com segurança e estilo.',
                   '{nome} é um incensário em gesso que deixa o canto de meditação ou o altar mais bonito.'],
    'castical': ['{nome}: castiçal de gesso para velas, ótimo em mesas, altares e decoração de eventos.',
                 '{nome} é um castiçal em gesso que dá um ar clássico à mesa e ao altar.'],
    'peanha': ['{nome}: peanha de gesso, o suporte de parede para apoiar imagens de santos e orixás.',
               '{nome} é uma peanha em gesso, ideal para colocar imagens na parede, no oratório ou no congá.'],
    'pedestal': ['{nome}: pedestal de gesso para dar destaque a imagens, vasos e arranjos.',
                 '{nome} é um pedestal em gesso que eleva a peça e valoriza a decoração.'],
    'coluna': ['{nome}: coluna de gesso para apoiar imagens, vasos e arranjos, com acabamento clássico.',
               '{nome} é uma coluna em gesso que funciona como suporte e como peça de decoração ao mesmo tempo.'],
    'vaso': ['{nome}: vaso decorativo em gesso, com desenho que se destaca sozinho ou com arranjo.',
             '{nome} é um vaso em gesso de acabamento clássico, bonito em aparadores, estantes e mesas.'],
    'centro': ['{nome}: peça de gesso para centro de mesa, aparador ou buffet.',
               '{nome} é uma peça em gesso para mesa e aparador, bonita sozinha ou com frutas e enfeites.'],
    'busto': ['{nome}: busto em gesso com acabamento escultórico, peça de destaque para estante, mesa ou ateliê.',
              '{nome} é um busto em gesso de linhas clássicas, muito usado em decoração e como modelo de desenho.'],
    'kit': ['{nome}: kit de peças em gesso que combinam entre si.',
            '{nome} reúne peças em gesso pensadas para serem usadas juntas.'],
    'presepio': ['{nome}: presépio em gesso para montar o Natal em família.',
                 '{nome} é um presépio em gesso, tradicional e cheio de significado para o Natal.'],
}
ABERTURA_SECAO = {
    'catolicos': ['Imagem de {nome} em gesso, com feições delicadas e detalhes bem marcados.',
                  '{nome} em gesso: imagem sacra moldada com cuidado, de expressão serena e detalhes bem definidos.'],
    'umbanda-candomble': ['Imagem de {nome} em gesso, com os detalhes e símbolos que fazem a diferença no altar.',
                          '{nome} em gesso: imagem de axé com traços bem definidos, feita para ser pintada com capricho.'],
    'esoterico': ['{nome} em gesso, peça de forte simbolismo para altares, ambientes de meditação e decoração mística.',
                  '{nome} em gesso: uma peça cheia de significado para quem gosta de esoterismo e mitologia.'],
    'budas-oriental': ['{nome} em gesso, para trazer calma e equilíbrio à decoração.',
                       '{nome} em gesso: peça de inspiração oriental que combina com cantos de meditação, salas e escritórios.'],
    'etnias': ['{nome} em gesso, peça de decoração com traços culturais marcantes.',
               '{nome} em gesso: escultura que celebra a cultura e a arte popular, linda na estante ou no aparador.'],
    'animais': ['{nome} em gesso, escultura de animal com detalhes bem trabalhados.',
                '{nome} em gesso: um bicho cheio de personalidade para enfeitar a casa ou o jardim de inverno.'],
    'cachorros-gatos': ['{nome} em gesso, para quem ama cachorros e gatos.',
                        '{nome} em gesso: escultura pet cheia de fofura e de detalhes.'],
    'personagens': ['{nome} em gesso, personagem querido para decorar o quarto, a estante ou a festa.',
                    '{nome} em gesso: peça divertida e cheia de detalhes, que faz sucesso com crianças e colecionadores.'],
    'futebol': ['{nome} em gesso, para torcedores que levam o time para a decoração.',
                '{nome} em gesso: presente certeiro para quem vive o futebol.'],
    'natal-datas': ['{nome} em gesso, peça para deixar a casa no clima da data.',
                    '{nome} em gesso: decoração temática que volta todo ano para a estante e a mesa.'],
    'decoracao': ['{nome} em gesso, peça decorativa de personalidade para salas, quartos e escritórios.',
                  '{nome} em gesso: escultura decorativa que dá um toque de arte a qualquer ambiente.'],
    'vasos-e-colunas': ['{nome} em gesso, peça clássica de decoração.',
                        '{nome} em gesso: acabamento clássico para valorizar a decoração.'],
}
USO_SECAO = {
    'catolicos': 'Fica linda no oratório, na sala ou no quarto e é um ótimo presente de batizado, crisma, primeira comunhão e casamento.',
    'umbanda-candomble': 'Ideal para o congá, o altar de casa e o terreiro, e muito procurada por artesãos que pintam imagens religiosas para vender.',
    'esoterico': 'Combina com altares, cantos de meditação, lojas esotéricas e decoração com proposta mística.',
    'budas-oriental': 'Fica bem em salas, cantos de meditação, consultórios e espaços de yoga.',
    'etnias': 'Valoriza estantes, aparadores e cantinhos de decoração com estilo afro, rústico ou étnico.',
    'animais': 'Decora salas, varandas cobertas e estantes, e é uma peça que vende bem pintada.',
    'cachorros-gatos': 'Pintada nas cores do bichinho, vira presente personalizado e lembrança para tutores.',
    'personagens': 'Ótima para quarto infantil, decoração de festa de aniversário e lembrancinha.',
    'futebol': 'Vai bem no escritório, no quarto, no bar de casa e na área do churrasco.',
    'natal-datas': 'Pintada a seu gosto, decora a casa, a mesa e vitrines de loja na data.',
    'decoracao': 'Combina com salas, quartos, escritórios e lojas, tanto pintada quanto em tons neutros.',
    'vasos-e-colunas': 'Uma base versátil para pintura, pátina, envelhecimento ou acabamento dourado.',
}
USO_TIPO = {
    'quadro': 'Pintado à mão, vira uma peça única para salas, quartos, altares e espaços religiosos.',
    'mandala': 'Para a parede da sala, do altar ou do espaço de atendimento, pintada nas cores que você preferir.',
    'mascara': 'Ganha muita força com pintura em tons terrosos, pátina ou dourado.',
    'peanha': 'Deixa a imagem em destaque e protegida, no alto da parede.',
    'vaso': 'Por ser de gesso, não deve receber água direto: use flores secas, artificiais ou um recipiente por dentro.',
}

# Parágrafos iguais em todas as peças (também usados pelo site em src/lib/describe.ts)
FIXOS = {
    'acabamento_pintada': ('Escolha o acabamento: crua, em gesso branco liso, pronta para receber a sua pintura; '
                           'ou pintada à mão na nossa fábrica, nas cores tradicionais da peça, em até 7 dias úteis.'),
    'acabamento_crua': ('Vai crua, em gesso branco liso, pronta para receber a sua pintura. '
                        'Prefere a peça já pintada? Fale com a gente no WhatsApp para combinar cores e prazo.'),
    'dica': ('Dica para pintar: tire o pó com um pincel seco, lixe de leve alguma rebarba, passe uma demão de seladora '
             'ou base acrílica e só então a tinta (acrílica ou PVA). Um verniz no final protege a pintura.'),
    'fabrica': ('Feita uma a uma na nossa fábrica em São Paulo: pequenas variações de acabamento são naturais '
                'em peça artesanal. O gesso é para uso interno, longe de umidade e chuva.'),
    'atacado': 'Revende artesanato? No atacado o pedido mínimo é de R$ 300, e você pode misturar modelos e tamanhos.',
}

def descrever(nome, secao, dims, ref, pintada):
    tipo = _tipo(nome)
    nome_txt = nome.strip()
    abertura = _pick(nome_txt + secao, ABERTURA.get(tipo) or ABERTURA_SECAO.get(secao) or ABERTURA_SECAO['decoracao'])
    abertura = abertura.format(nome=nome_txt)
    abertura = abertura[0].upper() + abertura[1:]
    uso = USO_TIPO.get(tipo) or USO_SECAO.get(secao, USO_SECAO['decoracao'])
    porte = _porte(dims)
    medida = f' Peça {porte}, com {dims} (altura x largura).' if dims else ''
    p1 = f'{abertura}{medida} {uso}'

    p2 = FIXOS['acabamento_pintada'] if pintada else FIXOS['acabamento_crua']
    return '\n\n'.join([p1, p2, FIXOS['dica'], FIXOS['fabrica'], FIXOS['atacado']])


def seo(nome, secao, dims):
    base = f'{nome} em gesso' + (f' ({dims})' if dims else '')
    return (base + ', crua para pintar ou pintada. Direto da fábrica Molde & Cor em São Paulo, varejo e atacado.')[:158]


def titulo(nome, dims):
    """Mesmo formato de productTitle (src/lib/seo.ts): 'Pantera P em Gesso 25 x 17 cm para Pintar'."""
    d = f' {dims}' if dims else ''
    full = f'{nome} em Gesso{d} para Pintar'
    return full if len(full) <= 58 else f'{nome} em Gesso{d}'[:58]
