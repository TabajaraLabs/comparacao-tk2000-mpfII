# Visão geral: MPF-II e TK2000

**Multitech Micro-Professor MPF-II** (Multitech, Taiwan, 1982) é um micro de 6502 que roda um BASIC derivado do Applesoft e é *quase* compatível com o Apple II+. **TK2000** (Microdigital, Brasil, 1984; **TK2000 II** em 1985) é um clone brasileiro do MPF-II, com BASIC em português.

Este repositório documenta as duas máquinas e prova, byte a byte, o que as diferencia:

* **ROMs idênticas em 95,7 %.** As 706 diferenças estão em 23 regiões: tradução das mensagens, troca de 3+3 comandos do BASIC, um bloco novo de código ($C100–$C28C: mini-assembler, `SOUND`, `PDL`), o banner de reset e o comando `MOTOR`. Veja `02_diferencas_das_roms.md`.
* **Desmontagens** reproduzíveis (`disasm/`): `make verify` remonta com ca65/ld65 e compara com as ROMs originais byte a byte.
* **Hardware** e mapa de E/S comparados (`03_…`, `04_…`).
* **Expansão de memória de 64/128 KB do TK2000 II**, com guia de uso (`05_…`).
* **Emuladores** (`06_…`) e **referências** (`07_…`).

## O que cada máquina "quase é"

Ambas se parecem com um Apple II+, mas diferem:

| | Apple II+ | MPF-II / TK2000 |
|---|---|---|
| Texto | modo texto em hardware | desenhado por software com gerador em ROM ($F200) |
| Teclado | latch em $C000/$C010 | matriz varrida por $C000 (saída) e $C010 (entrada) |
| 2ª página de vídeo | $4000 | $A000 |
| Slots | 8 slots Apple | 1 conector de 50 pinos (não é slot Apple) |
| Joystick | sim | só no TK2000 |
| ROM | 12 KB ($D000–$FFFF) | 16 KB ($C000–$FFFF) |
| BASIC | Applesoft | Applesoft **realocado** (≈$0C80–$0D40 abaixo do original) com pequenas modificações |

Por isso programas do Apple II+ que usam texto/teclado direto não rodam, mas programas BASIC e muitos de linguagem de máquina que usam apenas as rotinas do Monitor rodam.

## Estado da documentação

* A desmontagem tem **cobertura de código de cerca de 80 %**; o restante são tabelas e dados. Foram nomeadas ~190 rotinas (nomes de Fábio Belavenuto), as tabelas do BASIC foram decodificadas e as diferenças entre as ROMs comentadas.
* **Não** há ainda comentário linha a linha de todas as rotinas do interpretador (herdadas do Applesoft); onde o comentário falta, a rotina tem o nome conhecido do Applesoft/Monitor, quando há.
* Pontos não confirmados estão marcados como "a confirmar" em cada documento.
