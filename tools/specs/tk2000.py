# -*- coding: utf-8 -*-
from common import *
HEADER = ['ROM do TK2000 (Microdigital, 1984/85), 16 KB em $C000-$FFFF - arquivo rom/TK2000-I-II.rom',
          'MD5 d22a17fe5f0ee222a3efe843c79494c3',
          'Desmontagem gerada por tools/gen_disasm.py; reconstroi a ROM byte a byte (make verify).',
          'Nomes de simbolos: Fabio Belavenuto (TK2000.sym). Enderecos de E/S: ver docs/04_mapa_de_memoria_e_es.md',
          'Diferencas em relacao ao MPF-II marcadas com "[DIF]": ver docs/02_diferencas_das_roms.md']
SEEDS = load_seeds('tk2000.txt')
TABLES = TABLES_COMMON
SECTIONS = {
 0xC100: '[DIF] $C100-$C28C: codigo exclusivo do TK2000 (no MPF-II esta area e $FF): mini-assembler, SOUND, PDL',
 0xC2D6: 'Tabela de despacho das instrucoes BASIC (endereco-1, usada por RTS)',
 0xC356: 'Tabela de despacho das funcoes (enderecos exatos)',
 0xC388: '[DIF] Vetores dos comandos extras (apos MID$): LM, MOTOR, TK2000, MP, MA',
 0xC392: 'Tabela de operadores aritmeticos (prioridade + endereco-1)',
 0xC3B0: 'Palavras-chave do BASIC (ultimo caractere com bit 7 ligado)',
 0xC54F: '[DIF] Mensagens de erro em PORTUGUES (no MPF-II: ingles)',
}
ROUTINES = {
 0xC100: ('[DIF] Mini-assembler (bloco exclusivo do TK2000)', 'Parente do mini-assembler do Integer BASIC da Apple; usa as tabelas de mnemonicos FMT1/FMT2/CHAR1/CHAR2/MNEML/MNEMR em $F962-$FA3F.'),
 0xC192: ('[DIF] Entrada do mini-assembler (comando ASS)', 'Toca o sino, usa "!" ($A1) como prompt e le a linha com GETLNZ.'),
 0xC240: ('[DIF] SOUND freq,duracao', 'Avalia dois bytes e bate no alto-falante ($C030) em laco. Substitui o token FLASH do Applesoft.'),
 0xC271: ('[DIF] PDL(n)', 'Dispara $C070, conta ate $C064+X ficar com bit 7 baixo e devolve o valor. O MPF-II nao tem interface de paddle.'),
 0xEB7D: ('[DIF] MOTOR n', 'Avalia um byte 0-3 e le $C052+n (n>=2 soma 2): liga/desliga motores A/B do cassete pelo 74LS259 (U36).'),
}
COMMENTS = {
 0xC6FF: '[DIF] deslocamento da mensagem de erro padrao muda (mensagens em portugues tem tamanho diferente)',
 0xC73B: '',
}
COMMENTS = {k: v for k, v in COMMENTS.items() if v}
