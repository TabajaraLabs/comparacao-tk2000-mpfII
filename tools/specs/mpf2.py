# -*- coding: utf-8 -*-
from common import *
HEADER = ['ROM do MPF-II (Multitech, 1982), 16 KB em $C000-$FFFF - arquivo rom/mpf_ii.rom',
          'MD5 81766d02c5021b8bdbd6a7938a749ef5 (extraida do MAME, mpf2.zip)',
          'Desmontagem gerada por tools/gen_disasm.py; reconstroi a ROM byte a byte (make verify).',
          'Nomes de simbolos: Fabio Belavenuto (TK2000.sym). Enderecos de E/S: ver docs/04_mapa_de_memoria_e_es.md',
          'Diferencas em relacao ao MPF-II marcadas com "[DIF]": ver docs/02_diferencas_das_roms.md']
SEEDS = load_seeds('mpf2.txt')
TABLES = TABLES_COMMON
SECTIONS = {
 0xC100: '[DIF] $C100-$C28C: area VAZIA ($FF) no MPF-II; no TK2000 contem mini-assembler, SOUND e PDL',
 0xC2D6: 'Tabela de despacho das instrucoes BASIC (endereco-1, usada por RTS)',
 0xC356: 'Tabela de despacho das funcoes (enderecos exatos)',
 0xC388: '[DIF] Vetores dos comandos extras (apos MID$): HC, PRTON, PRTOFF, MP, MA',
 0xC392: 'Tabela de operadores aritmeticos (prioridade + endereco-1)',
 0xC3B0: 'Palavras-chave do BASIC (ultimo caractere com bit 7 ligado)',
 0xC54F: '[DIF] Mensagens de erro em INGLES (no TK2000: portugues)',
}
ROUTINES = {
 0xEB7D: ('[DIF] HC (hard copy)', 'Chama FBB2 e envia $90 ao COUT. No TK2000 este endereco e a rotina MOTOR.'),
 0xEB86: ('[DIF] PRTON', 'Grava 1 em $0441 (liga a saida para impressora).'),
 0xEB8C: ('[DIF] PRTOFF', 'Grava 0 em $0441 (desliga a impressora).'),
}
COMMENTS = {
 0xC6FF: '[DIF] deslocamento da mensagem de erro padrao muda (mensagens em portugues tem tamanho diferente)',
 0xC73B: '',
}
COMMENTS = {k: v for k, v in COMMENTS.items() if v}
