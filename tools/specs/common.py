# -*- coding: utf-8 -*-
"""Definicoes compartilhadas entre as ROMs do MPF-II e do TK2000 (mesmos enderecos)."""
import os
HERE = os.path.dirname(os.path.abspath(__file__))

def load_seeds(name):
    return [int(x, 16) for x in open(os.path.join(HERE, 'seeds', name)).read().split()]

# Nomes de Fabio Belavenuto (TK2000.sym, ~186 simbolos; enderecos validos nas duas ROMs fora das regioes de diferenca)
LABELS, EQUATES = {}, {}
for ln in open(os.path.join(HERE, 'seeds', 'TK2000_fabio.sym'), encoding='latin1'):
    p = ln.split()
    if len(p) == 2:
        a = int(p[0], 16)
        if a >= 0xC000:
            LABELS[a] = p[1]
        else:
            EQUATES[p[1]] = (a, 'simbolo de Fabio Belavenuto (TK2000.sym)')
for k, v in {'TK2000': 'CMDTK2000'}.items():
    pass

TABLES_COMMON = [
    dict(start=0xC000, end=0xC100, kind='bytes'),
    dict(start=0xC2D6, end=0xC356, kind='words-1'),   # enderecos-1 das instrucoes BASIC (despacho por RTS)
    dict(start=0xC356, end=0xC388, kind='words'),     # enderecos exatos das funcoes
    dict(start=0xC392, end=0xC3B0, kind='math'),      # operadores: prioridade + endereco-1
    dict(start=0xC3B0, end=0xC54F, kind='ftext'),     # palavras-chave (ultimo caractere com bit 7)
    dict(start=0xC54F, end=0xC653, kind='ftext'),     # mensagens de erro
]

IO_COMMENTS = {
    0xC000: 'teclado: porta de SAIDA (varredura da matriz) / dados da impressora',
    0xC010: 'porta de ENTRADA: teclas, ocupado da impressora, entrada do cassete',
    0xC020: 'inverte a saida do cassete',
    0xC030: 'inverte o alto-falante',
    0xC050: 'U36 (74LS259): bit 0 = COR (C050/C051)',
    0xC052: 'U36: bit 1 = motor A do cassete (C052 desliga / C053 liga)',
    0xC054: 'U36: bit 2 = pagina de video (C054 pag.1 / C055 pag.2)',
    0xC056: 'U36: bit 3 = motor B do cassete (C056 desliga / C057 liga)',
    0xC058: 'U36: bit 4 = STROBE da impressora (C058/C059)',
    0xC05A: 'U36: bit 5 = MAP, mapa ROM/RAM de $C100-$FFFF (C05A = ROM / C05B = RAM)',
    0xC05E: 'controle do teclado',
    0xC064: 'leitura de paddle/joystick (TK2000; o MPF-II nao tem)',
    0xC070: 'dispara o temporizador dos paddles / entrada de cassete',
    0xC080: 'expansao interna de 64/128K (TK2000 II): registradores de estado e banco',
}
