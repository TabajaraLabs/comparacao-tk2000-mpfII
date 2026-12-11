# Diferenças entre as ROMs do MPF-II e do TK2000

Comparação byte a byte de `rom/mpf_ii.rom` (MD5 `81766d02c5021b8bdbd6a7938a749ef5`, extraída do MAME) com `rom/TK2000-I-II.rom` (MD5 `d22a17fe5f0ee222a3efe843c79494c3`). Ambas têm 16384 bytes e ocupam $C000–$FFFF.

**Resultado:** 706 bytes diferem (**95,7 % idênticos**), agrupados em **23 regiões** (lacunas de mais de 16 bytes separam regiões; reproduza com `make diff`). Os três vetores são iguais: NMI $03FB, RESET $FA62, IRQ $FA40. Toda a parte de Monitor, vídeo, teclado, cassete, impressora e o interpretador BASIC (um Applesoft realocado) são o mesmo código; a Microdigital fez **traduções, trocou 3+3 comandos e acrescentou um bloco de código em $C100–$C28C**.

> Nota de método: os endereços abaixo valem para as duas ROMs (o mesmo offset). Cada achado foi confirmado olhando a desmontagem das duas (`disasm/`), exceto onde está escrito "a confirmar".

## Tabela das 23 regiões

| # | Região | Bytes | MPF-II | TK2000 | O que é |
|---|---|---:|---|---|---|
| 1 | $C100–$C28C | 391 | $FF (vazio) | código | **Bloco novo da Microdigital**: mini-assembler (comando `ASS`), `SOUND` e `PDL()` (ver §1) |
| 2 | $C2EA–$C2ED | 4 | vetores de `PR#`/`IN#` | $C100 e $C192 | Vetores das instruções `DSK` e `ASS` (substituem `PR#` e `IN#`) |
| 3 | $C314–$C315 | 2 | vetor de `FLASH` (Applesoft) | $C23F | Vetor de `SOUND` (endereço−1; entra em $C240) |
| 4 | $C362–$C363 | 2 | vetor de `PDL` | $C270 | Vetor da função `PDL()` do TK2000 (entra em $C271) |
| 5 | $C388–$C38D | 5–6 | `HC`,`PRTON`,`PRTOFF`,`MP`,`MA` | `LM`,`MOTOR`,`TK2000`,`MP`,`MA` | Vetores dos 5 comandos extras (§3) |
| 6 | $C3D3–$C3D8 | 6 | `PR#` `IN#` | `DSK` `ASS` | Nomes das palavras-chave |
| 7 | $C435–$C439 | 5 | `FLASH` | `SOUND` | Nome da palavra-chave |
| 8 | $C53D–$C649 | 228 | mensagens em **inglês**; extras `HC`/`PRTON`/`PRTOFF` | mensagens em **português**; extras `LM`/`MOTOR`/`TK2000` | Nomes dos comandos extras e **todas as mensagens de erro** (§2) |
| 9 | $C700 | 1 | `ldx #$4D` | `ldx #$47` | Deslocamento da mensagem de erro padrão (ver §2) |
| 10 | $CBBE | 1 | $D2 | $D3 | Deslocamento de mensagem de erro |
| 11 | $CC9F–$CCA2 | 2 | `ldx #$16`; `bit $E0xx` | `ldx #$14` | Deslocamento de mensagem de erro (o byte seguinte é um `BIT` de salto) |
| 12 | $CFD0 | 1 | `ldx #"*"` | `ldx #"$"` | Letra de **tipo de variável** na mensagem de erro (ver §2) |
| 13 | $D007–$D01E | 22 | `?EXTRA IGNORED` / `?REENTER` | `EXTRA IGNORADO` / `REDIGITE` | Mensagens do `INPUT` |
| 14 | $D09F | 1 | `ldx #$A3` | `ldx #$A4` | Deslocamento de mensagem (erro de tipo) |
| 15 | $D1F2 | 1 | `ldx #$10` | `ldx #$0C` | Deslocamento de mensagem |
| 16 | $D4B1–$D4B9 | 3 | `ldx #$6B` … | `ldx #$69` … | Deslocamento de mensagem |
| 17 | $D4D7 | 1 | `ldx #"*"` | `ldx #"$"` | Idem 12 |
| 18 | $D626–$D629 | 2 | `ldx #$95`; `bit $E0A2` | `ldx #$96`; `bit $DDA2` | Deslocamento + alvo do `BIT` de salto |
| 19 | $D74B | 1 | `ldx #$BF` | `ldx #$BD` | Deslocamento de mensagem |
| 20 | $DBF0 | 1 | `ldx #$45` | `ldx #$40` | Deslocamento de mensagem |
| 21 | $DDFC | 1 | `ldx #$85` | `ldx #$86` | Deslocamento de mensagem |
| 22 | $EB7E–$EB90 | 19 | rotina `HC` (+ `PRTON`/`PRTOFF` logo após) | rotina `MOTOR` | Código do primeiro comando extra (§3) |
| 23 | $F597–$F59C | 6 | `]` `[` `-` `F` `P` `M` | `0` `0` `0` `2` `K` `T` | Texto do **banner de reset** em ordem invertida, bit 7 ligado: "MPF-][" × "TK2000" |

## 1. O bloco novo $C100–$C28C (somente TK2000)

No MPF-II a área é preenchida com $FF. No TK2000 ela guarda três rotinas independentes:

* **Mini-assembler ($C100–$C23C)** — é parente do mini-assembler do Integer BASIC da Apple (mesma estrutura: prompt `!`, uso das tabelas de mnemônicos do Monitor). Usa as tabelas `FMT1/FMT2/CHAR1/CHAR2/MNEML/MNEMR` do Monitor em $F962–$FA3F. A entrada de usuário é `ASS` ($C192): toca o sino, usa **`!`** ($A1) como prompt e lê a linha com `GETLNZ`.
* **`SOUND freq,dur` ($C240–$C26E)** — avalia dois bytes (`GTBYT` $DA12) e bate no alto-falante (`LDA $C030`) em laço duplo. Ocupa o lugar do token `FLASH` do Applesoft (no MPF-II o token continua se chamando `FLASH`).
* **`PDL(n)` ($C271–$C28C)** — dispara `$C070`, conta com `LDA $C064,X` até o bit 7 cair e devolve o valor em ponto flutuante por `SNGFLT` ($D61B). **O MPF-II não tem interface de paddle/joystick**.

O vetor de `DSK` ($C2EA) aponta para o início do bloco ($C100), que é o começo do código do mini-assembler. Como `DSK` deveria ser um comando de disco, essa ligação **não está explicada**: pode ser que a tabela de despacho esteja fora de ordem em relação aos nomes, ou que `DSK` reaproveite esse código. Fica como ponto a confirmar.

## 2. Mensagens e deslocamentos de erro

O Applesoft guarda as mensagens de erro numa tabela contínua ($C54F; cada mensagem termina com bit 7 ligado) e as instruções de erro fazem `LDX #deslocamento` e saltam a `ERROR` ($C701). Como o texto em português tem outro tamanho que o inglês, **cada** `LDX #n` de erro muda: são as regiões 9–12, 14–21 (um byte cada). Elas não são mudanças de lógica.

| Erro | MPF-II | TK2000 |
|---|---|---|
| NEXT sem FOR | `NEXT WITHOUT FOR` | `NEXT SEM FOR` |
| Sintaxe | `SYNTAX` | `SINTAXE` |
| RETURN sem GOSUB | `RETURN WITHOUT GOSUB` | `RETURN SEM GOSUB` |
| Fim dos DATA | `OUT OF DATA` | `NAO HA MAIS DATA` |
| Quantidade ilegal | `ILLEGAL QUANTITY` | `VALOR ILEGAL` |
| Overflow | `OVERFLOW` | `ESTOURO` |
| Memória | `OUT OF MEMORY` | `EXCEDE MEMORIA` |
| Instrução indefinida | `UNDEF'D STATEMENT` | `COMANDO NAO DEFINIDO` |
| Índice | `BAD SUBSCRIPT` | `INDICE ILEGAL` |
| DIM duplo | `REDIM'D ARRAY` | `RE'DIM' DE ARRAY` |
| Divisão por zero | `DIVISION BY ZERO` | `DIVISAO POR ZERO` |
| Direto ilegal | `ILLEGAL DIRECT` | `COMANDO ILEGAL` |
| Tipos | `TYPE MISMATCH` | `INCOMPATIVEL` |
| String longa | `STRING TOO LONG` | `EXCEDE STRING` |
| Fórmula complexa | `FORMULA TOO COMPLEX` | `FORMULA MUITO COMPLEXA` |
| Continuar | `CAN'T CONTINUE` | `IMPOSSIVEL` |
| Função indefinida | `UNDEF'D FUNCTION` | `FUNCAO NAO DEFINIDA` |
| Sufixo | ` ERROR` / ` IN ` | ` #ERRO` / ` EM ` |

(A tabela foi lida diretamente de $C54F nas duas ROMs; "BREAK" é igual.) As regiões 12 e 17 trocam o caractere `*` por `$`: são letras que o Applesoft imprime depois do número do erro e identificam o tipo de variável; no TK2000 a ROM usa `$`.

## 3. Os cinco comandos extras (depois de `MID$`)

O Applesoft padrão termina a tabela de palavras-chave em `MID$`. As duas ROMs acrescentam cinco nomes, com vetores na tabela de $C388 (endereço−1):

| # | MPF-II | Vetor | TK2000 | Vetor |
|---|---|---|---|---|
| 1 | `HC` | $EB7D: `JSR $FBB2`; envia $90 ao `COUT` (cópia para impressora) | `LM` | $FF61 |
| 2 | `PRTON` | $EB86: grava 1 em $0441 | `MOTOR` | $EB7D: lê `$C052+n` (n=0…3; n≥2 soma 2) = motores A/B do cassete (74LS259 U36: Q1 e Q3) |
| 3 | `PRTOFF` | $EB8C: grava 0 em $0441 | `TK2000` | $03F8 (vetor em RAM da página 3, definido pelo usuário; o rótulo `TK2000` de Fábio Belavenuto) |
| 4 | `MP` | $EBF8 | `MP` | $EBF8 |
| 5 | `MA` | $EC00 | `MA` | $EC00 |

`MP`/`MA` são idênticos nas duas máquinas; a Microdigital trocou a impressora (`HC`/`PRTON`/`PRTOFF`) por controle de motor de cassete e um gancho para o usuário. A função de `LM` ($FF61) e de `MP`/`MA` (movimento de/para a RAM extra? a confirmar) **fica em aberto**.

## 4. Mudanças de comandos do Applesoft

| Applesoft/MPF-II | TK2000 | Observação |
|---|---|---|
| `PR#` | `DSK` | vetor $C2EA → $C100 |
| `IN#` | `ASS` | vetor $C2EC → $C192 (mini-assembler) |
| `FLASH` | `SOUND` | vetor $C314 → $C240 |
| `PDL` (sem hardware no MPF) | `PDL` (lê o joystick/paddle) | vetor $C362 → $C271 |

## 5. Banner de reset

O texto exibido no boot é desenhado a partir de uma tabela de 6 caracteres em ordem inversa: `]`,`[`,`-`,`F`,`P`,`M` ("MPF-][") no MPF-II e `0`,`0`,`0`,`2`,`K`,`T` ("TK2000") no TK2000 (região 23, $F597). A sequência de 8 bytes que a precede ($FF,$3C) é comum.

## 6. A ROM "do emulador" de Fábio Belavenuto

O arquivo `rom/TK2000_emulador_Fabio_patch.rom` (MD5 `7283ce852505397e89ae614c1ac3f016`) difere da ROM original em apenas **19 bytes**: nas rotinas de cassete de $EDCA–$EDD5 e $EDE1–$EDE2 e em $FCEC–$FCEF e $FCFD (esperas), alterados para acelerar o emulador. **Não use esta ROM em hardware real.**

## 7. Como verificar

```
make verify   # remonta as duas desmontagens e compara byte a byte
make diff     # reproduz a lista de regiões desta página
```
