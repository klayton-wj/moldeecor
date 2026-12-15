# Seções da loja e a regra que coloca cada peça na sua seção (pelo nome).
# A primeira regra que casar vence; sem regra, vale o mapa da categoria antiga.
import re, unicodedata

SECOES = [  # (slug, nome, ordem)
    ('catolicos', 'Santos e Arte Sacra', 1),
    ('umbanda-candomble', 'Umbanda e Candomblé', 2),
    ('esoterico', 'Esotérico e Mitologia', 3),
    ('budas-oriental', 'Budas e Oriental', 4),
    ('etnias', 'Africanas e Etnias', 5),
    ('animais', 'Animais', 6),
    ('cachorros-gatos', 'Cachorros e Gatos', 7),
    ('personagens', 'Personagens', 8),
    ('futebol', 'Futebol', 9),
    ('natal-datas', 'Natal e Datas', 10),
    ('decoracao', 'Decoração e Esculturas', 11),
    ('vasos-e-colunas', 'Vasos, Colunas e Pedestais', 12),
]

def norm(s):
    s = unicodedata.normalize('NFKD', s).encode('ascii', 'ignore').decode().lower()
    return re.sub(r'\s+', ' ', s)

W = lambda *ws: r'\b(' + '|'.join(ws) + r')'
REGRAS = [
    # Exceções diretas (nome que engana)
    ('personagens', W('louro jose', 'pantera negra', 'baby yoda', 'capitao america', 'homem ferro', 'bob marley', 'labubu', 'pucca')),
    ('animais', W('urso mesa de centro')),
    ('futebol', W('corinthians', 'flamengo', 'palmeiras', 'santos$', 'quadro santos', 'quadro sao paulo', 'taca da copa', 'bola', 'chuteira', 'camisa', 'libertadores')),
    ('natal-datas', W('papai noel', 'presepio', 'arvore de natal', 'halloween', 'abobora halloween')),
    ('personagens', W('batman', 'bart', 'ben 10', 'bluey', 'bob esponja', 'shrek', 'fiona', 'coringa', 'alerquina', 'homem aranha', 'homem de ferro',
                      'capitao america', 'cascao', 'cebolinha', 'monica', 'magali', 'chase', 'marshall', 'skye', 'patrulha', 'chaves', 'chiquinha', 'kiko',
                      'seu madruga', 'chucky', 'darth vader', 'stormtrooper', 'funko', 'galinha pintadinha', 'gata marie', 'gato tom', 'gato de botas',
                      'goku', 'vegeta', 'naruto', 'groot', 'hello kitty', 'hulk', 'kratos', 'thanos', 'marsha', 'mickey', 'minnie', 'minions',
                      'moranguinho', 'mulher maravilha', 'olaf', 'frozen', 'patata', 'patati', 'peppa', 'pica pau', 'piu piu', 'rei leao',
                      'scooby', 'stitch', 'super ?man', 'superman', 'ursinho pooh', 'wolverine', 'capivara juca', 'branca de neve', 'burro do shrek',
                      'cozinheiro', 'busto segredo', 'porquinho pua', 'pinguin', 'unicornio', 'ursinho com gorro', 'daruma')),
    ('budas-oriental', W('buda', 'budinha', 'budas', 'ganesha', 'rama', 'sita', 'hindu', 'lakshmi', 'samurai', 'sete deuses da sorte', 'namoradeira japonesa')),
    ('umbanda-candomble', W('exu', 'pombagira', 'pomba gira', 'cigan', 'caboclo', 'cabocla', 'preto velho', 'preta velha', 'boiadeiro', 'baiana', 'bahiana',
                            'capitao do mar', 'marinheiro', 'ere', 'cosme', 'malandr', 'cabare', 'ze pilintra', 'maria padilha', 'maria navalha',
                            'maria mulambo', 'maria farrapo', 'tata caveira', 'rosa caveira', 'tranca rua', 'congar', 'alguidar', 'mini machado',
                            'mini lanca', 'iemanja', 'oxum', 'ogum', 'oxossi', 'xango', 'iansa', 'nana', 'omolu', 'obaluae', 'oxala', 'oxumare',
                            'oba', 'ossain', 'ewa', 'yalode', 'santa sara', 'mae rainha', 'mini cartola', 'casal preto velho', 'indio pena branca',
                            'indio caboclo', 'mini casal preto velho', 'dama da noite', 'madame de turbante')),
    ('esoterico', W('hecate', 'triplice', 'freya', 'lilith', 'gaia', 'baphomet', 'bruxa', 'mago', 'piramide', 'mao de fatima', 'hamsa',
                    'deus da fortuna', 'deusa da fortuna', 'deusa da vitoria', 'dragao', 'esfinge', 'tutankamon', 'tutakamon', 'incensario', 'insensario',
                    'mandala da paz', 'mulher com lobo', 'quadro sol e lua', 'carranca', 'ofertorio', 'quadro asteca', 'venus', 'afrodite', 'artemis',
                    'eros', 'proserpina', 'quadro india e o lobo', 'caveira', 'cranio')),
    ('catolicos', W('nossa senhora', 'ns\\.', 'n\\. ?s', 'n\\.s', 'aparecida', 'santo', 'santa', 'sao ', 'jesus', 'cristo', 'sagrad', 'cruz', 'crucifixo',
                    'divino', 'espirito santo', 'santa ceia', 'anjo', 'anjinh', 'anjinho', 'nha chica', 'eliseu', 'jose,? ?maria', 'menina orando',
                    'menino orando', 'samaritana', 'medalha milagrosa', 'desatadora', 'graca', 'fatima', 'calice', 'leitao', 'pastorina')),
    ('cachorros-gatos', W('cachorr', 'beagle', 'buldog', 'bulldog', 'poodle', 'pug', 'pinscher', 'yorkshire', 'york', 'shih ?tzu', 'shitzu', 'labrador',
                          'pastor alemao', 'rottweiler', 'american bully', 'chihuahua', 'husky', 'maltes', 'shar pei', 'vira lata', 'vila lata',
                          'gato', 'gata', 'gatinho', 'gatos')),
    ('animais', W('coruj', 'corujao', 'elefante', 'leao', 'boi', 'cavalo', 'coelho', 'sapo', 'sapinho', 'galinha', 'pintinhos', 'gaviao', 'aguia',
                  'porco', 'porquinha', 'porcao', 'pantera', 'girafa', 'gorila', 'macaco', 'jabuti', 'tartaruga', 'cagado', 'pato', 'peixe',
                  'rinoceronte', 'tatu', 'touro', 'vaca', 'vaquinha', 'castor', 'capivara', 'camaleao', 'arara', 'tucano', 'borboleta', 'urso')),
    ('vasos-e-colunas', W('vaso', 'vasinho', 'coluna', 'pedestal', 'peanha', 'centro de mesa', 'fruteira', 'bule', 'castical', 'porta velas')),
]

ANTIGA = {'religioes': 'catolicos', 'animais': 'animais', 'etnias': 'etnias', 'animados': 'personagens',
          'vasos-e-colunas': 'vasos-e-colunas', 'diversificados': 'decoracao'}

# Ajustes revisados à mão (nome exato da peça -> seção)
AJUSTES = {
    'etnias': ["Africana com Saco D’agua", 'Cabeça Africana', 'Indio Chefe P', 'Carranca', 'Mascara Tribal Carranca', 'Quadro Asteca G',
               'Quadro Índia e o Lobo', 'Mascara Africana Coruja M', 'Mascara Africana Tartaruga M', 'Africana com Vaso',
               'Madame com Vaso na Mão', 'Mãe africana com Vaso P'],
    'decoracao': ['Bandeja Bubble', 'Davi Base Quadrada', 'Mascara Veneziana G', 'Pensador', 'Torso Feminino', 'Asas de Anjo com Coração',
                  'Busto de Beethoven', 'Busto de Davi M', 'Busto de Davi P', 'Mini Busto Maria Antonieta', 'Flor Porta Cigarro',
                  'Casal de Crianças com Gato', 'Maça', 'Moeda', 'Menina Vasinho', 'Menina Vasinho Silencio', 'Menina do Vaso'],
    'vasos-e-colunas': ['Coluna Anjo PP', 'Fruteira dos Anjos', 'Pedestal Anjos', 'Vaso do Cálice P', 'Vaso Arara', 'Vaso Coruja G', 'Vaso Coruja P'],
    'animais': ['Leitão', 'Elefante com Bola PP'],
    'budas-oriental': ['Daruma Japonês'],
}
_AJUSTE = {nome: slug for slug, nomes in AJUSTES.items() for nome in nomes}

def secao(nome, cat_antiga):
    if nome in _AJUSTE:
        return _AJUSTE[nome]
    n = norm(nome)
    for slug, rx in REGRAS:
        if re.search(rx, n):
            return slug
    return ANTIGA.get(cat_antiga, 'decoracao')
