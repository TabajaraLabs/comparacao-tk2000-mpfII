# Mapa de memória e de E/S: MPF-II × TK2000

## Mapa de memória (comum às duas máquinas)

| Faixa | Uso |
|---|---|
| $0000–$1FFF | RAM (página zero, pilha $0100, buffer de linha $0200, vetores $03F0–$03FF) |
| $2000–$3FFF | RAM — **tela de alta resolução, página 1** (no MPF-II: "primary display") |
| $4000–$9FFF | RAM (programas BASIC a partir de $0800) |
| $A000–$BFFF | RAM — **página 2 do vídeo** (no Apple II seria $4000; aqui é $A000) |
| $C000–$C0FF | **Entrada/saída** (256 bytes; $C000–$C07F usados pela placa principal, o resto reservado para a expansão: o TK2000 usa $C080–$C08F para a RAM extra e $C090–$C09F para o drive) |
| $C100–$FFFF | ROM de 16 KB (Monitor + BASIC; **a ROM começa em $C000**, mas os primeiros 256 bytes ficam encobertos pela E/S), ou RAM, conforme $C05A/$C05B |

A ROM de 16 KB ocupa $C000–$FFFF; **$C100–$FFFF pode ser trocada por RAM** com `$C05B` (e volta com `$C05A`). O manual do MPF-II chama a região de "mapa ROM/RAM". Detalhes do modelo do TK2000 II: manual técnico, capítulo V.

## Mapa de E/S

Legenda: **R** leitura, **W** escrita, **T** apenas o acesso (toggle, valor irrelevante). Endereços de E/S foram obtidos do manual do MPF-II (capítulo 4/5), do netlist da placa Rev. 3 do TK2000 (`docs/anexos/`), do emulador de Fábio Belavenuto (`tk_memoria.cpp`) e do uso real pela ROM (grep nas desmontagens).

| Endereço | Função | MPF-II | TK2000 | Uso na ROM |
|---|---|---|---|---|
| $C000 | **W**: saída de dados — varredura das colunas do teclado e dados da impressora | sim | sim (U24, 74LS273) | $F056–$F0A5 |
| $C010 | **R**: entrada — linhas do teclado, ocupado da impressora, entrada do cassete | sim | sim (U17, 74LS244) | idem |
| $C020 | T: inverte a saída do cassete | sim | sim (U37 CK2) | $FCE5 |
| $C030 | T: inverte o alto-falante | sim | sim (U37 CK1) | $C24F (SOUND), $FBE9 (bell) |
| $C050/$C051 | cor / preto-e-branco | sim | sim (U36 Q0) | $EB8E… |
| $C052/$C053 | motor A do cassete (off/on) | (livre) | sim (U36 Q1) | **MOTOR** ($EB7D) |
| $C054/$C055 | página de vídeo 1 / 2 | sim | sim (U36 Q2) | $E6FF–$EF36 |
| $C056/$C057 | motor B do cassete | (livre) | sim (U36 Q3) | **MOTOR** |
| $C058/$C059 | strobe da impressora | sim | sim (U36 Q4) | $EF33 |
| $C05A/$C05B | **MAP**: ROM (C05A) / RAM (C05B) em $C100–$FFFF | sim | sim (U36 Q5) | boot ($FAxx), expansão |
| $C05E/$C05F | controle do teclado | sim | sim | $F043, $F0A2 |
| $C064 | R: entrada de paddle/joystick | **não** | sim | **PDL** ($C27B) |
| $C070 | T: dispara o temporizador dos paddles / entrada de cassete | **não** | sim | **PDL** ($C274) |
| $C080–$C08B | **RAM extra de 64/128 K** (TK2000 II) | não | opcional | $EC7B, $EF3A |
| $C090–$C09F | Disk II (slot 1) | PROM da placa | PROM da placa | (ROM não usa) |

Observação: no Apple II a faixa $C0xx tem outra função (teclado em $C000/$C010, alto-falante em $C030 etc.), por isso o MPF-II e o TK2000 são "quase" um Apple II+, mas **não** executam programas que usam o teclado/vídeo diretamente.

## Teclado

Matriz varrida por software: grava-se em **$C000** a coluna e lê-se em **$C010** as linhas (no Apple II o teclado é um latch). A rotina de varredura e o tratamento dos códigos especiais ($88, $95, $98, $F0, $F1…) estão na ROM em $F043–$F0A5 e $FD0C–$FD8D (`CIN`/`RDKEY`, `GETLN`); é idêntica nas duas ROMs (nenhuma das 23 regiões de diferença toca no teclado).

## Vídeo

Não há modo de texto em hardware. O texto é **desenhado por software**, ponto a ponto, na memória de alta resolução ($2000 ou $A000) a partir do gerador de caracteres da ROM em **$F200** (rótulo `GERCHR`; tabela de gráficos em $F400, `GERGRF`). Os dumps de $F200–$F22F impressos no manual do MPF-II batem byte a byte com a ROM.
