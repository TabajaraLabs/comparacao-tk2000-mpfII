# TK2000 SRAM — levantamento do netlist para a CPLD (v1.07)

Fonte: netlist exportado da Rev. 3 (as duas folhas: `TK2000.kicad_sch` e `extras.kicad_sch`). Este documento complementa a especificação v1.05 e **corrige três pontos** dela (seção 6) e registra a geometria da PCB (seção 7).

## 1. Mapa de registradores de E/S ($C0xx), decodificado pelo U41 e pelo U38

O U41 (PAL do Victor Trucco) gera `DEVSEL` (pino 14, ativo em baixo, vai ao P2 pino 1 como `P2_IOSEL`) quando Ø1 = 0, A15–A14 = 1, A13–A8 = 0, com IODIS = 1: ou seja, **$C000–$C0FF durante Ø2 alto**. O U38 (74LS138) só habilita com IOSEL = 0 e **A7 = 0** (G2A) e decodifica A6–A4 (C, B, A):

| Faixa | Saída U38 | Vai para | Função |
|---|---|---|---|
| $C00x | Y0 (pino 15) | U24 CP (borda de subida) | porta de saída do teclado (273): D0–D7 → diodos → P3 |
| $C01x | Y1 (pino 14) | U17 /OEa e /OEb | leitura das linhas do teclado/joystick (244) |
| $C02x | Y2 (pino 13) | U37 CK2 | alterna a saída de cassete (/Q2 → R25) |
| $C03x | Y3 (pino 12) | U37 CK1 | alterna o alto-falante (Q1 → R60 → P2_SOUND) |
| $C04x | Y4 | — | sem uso |
| $C05x | Y5 (pino 10) | U36 /E | latch endereçável (abaixo) |
| $C06x, $C07x | Y6, Y7 | — | sem uso |
| **$C080–$C08F** | — | — | **livre** (o U38 exige A7 = 0): é onde a expansão se encaixa |

**U36 (74LS259):** entrada de dado D = **A0**, seleção do bit = A3, A2, A1; /C (limpa tudo) = RESET.

| Saída | Destino |
|---|---|
| Q0 | COR (R45, U10-8) |
| Q1 | motor A (D69) |
| Q2 | bit de página do vídeo (entra no mux no lugar de A15 do vídeo) |
| Q3 | motor B (D71) |
| Q4 | strobe da impressora (P3-2) |
| Q5 | **MAP** (pino 12 do U41; R31 de pull-up) |
| Q6 | sem uso |
| Q7 | D1 (anodo, linha do teclado) |

**U37 (74LS74):** cada flip-flop tem D ligado ao seu /Q, então cada acesso ao seu endereço inverte a saída (alto-falante e cassete).

**U50 (74LS138):** A, B, C = A13, A14, A15; /G2A = PHI1, /G2B = GND, G1 = IOSEL. Habilita fora de $C0xx com Ø1 baixo. Saídas usadas, ativas em baixo: **EXT6** ($6000, A15–A13 = 011), **EXT8** (100), **EXTC** (110), **EXTE** (111), todas para o P2 (pinos 35, 19, 41, 20).

## 2. Outros fatos do netlist que usam a CPLD

- O U41 já está ligado ao **P2**, ou seja, no barramento **depois** dos buffers U28, U35 (endereço) e U30 (dados). A CPLD fica nesse mesmo lado, sem mudar a temporização.
- **IOSEL (P2-1)** é saída e entrada ao mesmo tempo no PAL (pinos 14 e 19 ligados). Na CPLD vira sinal interno mais um pino de saída para o P2.
- **EXTM (P2-32) e IODIS (P2-39)** têm pull-ups (R29, R30) e vêm do slot de expansão.
- **ROM:** o PAL gera `ROM1_CS` (pino 15, para U39 via J6/J7) e `ROM2_CS` (pino 16, para U40 via J10/J11). Com ROM única sobra só um chip-select. Atenção: nos jumpers, o PAL alimenta pinos 20 e 22 (CE e OE) juntos.
- **CAS (pino 17 do PAL)** vai por J12 ao U33-10 (a porta que mistura com o Qc do U2): sai junto com as DRAMs.
- Cada DRAM tem **/RAS no pino 4** (rede do U2-P3, ou seja, Qa), **/CAS no pino 15** e dado nos pinos 2 e 14 ligados ao barramento (Din e Dout juntos), **/WE no pino 3** (R/W).
- A **folha extras** traz C1–C22, entre eles C12–C19 (desacoplamento das DRAMs: ligados a +12 V, −5 V e +5 V das DRAMs e ao GND), a interface de drive, a P1/P2.

## 3. Contagem de pinos da CPLD (estimativa)

| Grupo | Pinos |
|---|---|
| Entradas do barramento: A0–A15, Ø1 (PHI1), Ø2 (PHI2), R/W, RESET, EXTM, IODIS | 22 |
| Saídas: IOSEL, ROM CS, /CE, /OE, /WE da SRAM, A16–A18, EXT6/8/C/E, saídas do U36 (Q0, Q1, Q2, Q3, Q4, Q7), U37 (2) | 20 |
| Variante A: ainda Y0 (U24 CP) e Y1 (U17 /OE) | 2 |
| RGB: relógio de pixel, pixel serial (U7-QH), até 3 derivações da cadeia de atraso, paridade, 3 entradas de sincronismo, saídas R, G, B, CSYNC, HSYNC, VSYNC | ~15 |
| JTAG | 4 |
| **Total variante A** | **~63 de 84** (cerca de 21 livres) |

| Variante | Pinos | Folga |
|---|---|---|
| **A** (U24 e U17 montados) | ~63 | ~21 |
| **B'** (só U24 absorvido: D0–D7 como entrada + 8 saídas + /MR) | ~79 | ~5 |
| **B** (U24 e U17 absorvidos: 8 dados bidirecionais + 8 saídas + 8 linhas de entrada + /MR) | ~86 | **negativa (−2)** |

**Isso corrige a v1.05**, que dizia caber o nível 2 completo com 8 pinos de folga. A cifra anterior (24 pinos para o nível 2) esquecia as 8 linhas de entrada do U17 e o /MR. A variante B completa só cabe se eu enxugar o RGB (por exemplo, só CSYNC, sem HSYNC e VSYNC, e menos derivações do vídeo). Recomendação: montar a **A**; a **B'** (só U24) é a segunda etapa realista; a **B** completa fica condicionada ao número final de pinos de RGB. Nada disso exige outra placa, porque a pegada de U24 e U17 existe e os pinos da CPLD vão para as mesmas redes.

## 4. Riscos de projeto que já aparecem

1. **Latches sem relógio:** o U36 e o U24 hoje amostram **no fim do pulso de IOSEL** (Ø2 alto). Na CPLD isso vira um latch sensível a nível (ou amostragem com um relógio mais rápido). A hold do endereço depois da subida de Ø1 vira ponto de verificação na simulação e no 16702B.
2. **Pull-ups:** EXTM, IODIS, MAP (R31) são pull-ups externos; manter.
3. **Corrente do P2:** as saídas EXT6/8/C/E e IOSEL vão ao conector de expansão; a MAX7000S dá bem menos corrente que um LS138. Previsto um buffer só se a medição pedir.

## 5. Pinagem

Na MAX7000S a maioria dos pinos é intercambiável. Vou **fixar a pinagem depois do posicionamento na PCB**, escolhendo os pinos pela conveniência do roteamento (e o Quartus confirma a viabilidade).

## 6. Correções à especificação v1.05

1. **Pinos:** a variante B completa não cabe (seção 3).
2. **C1–C22 existem** (na folha extras), ao contrário do que cheguei a afirmar numa conversa; C12–C19 saem com as DRAMs, os demais ficam.
3. **O registrador de expansão** fica em $C080–$C08F, livre porque o U38 exige A7 = 0; o U41 já decodifica essa página inteira como DEVSEL, então a CPLD só precisa de A7 = 1 e A3–A0.

## 7. Geometria da PCB (lida do `TK2000.kicad_pcb` da Rev. 3 roteada)

Coordenadas em mm, sistema do KiCad (x cresce para a direita, **y cresce para baixo**: "topo" = y pequeno). Placa de **2 camadas** (F.Cu e B.Cu), FR-4 de 1,6 mm, 7.819 segmentos de trilha.

### 7.1 Contorno (Edge.Cuts)

- Retângulo **x 88,5 a 325,3 e y 47,5 a 217,3** (236,8 × 169,8 mm).
- Dois cantos inferiores **chanfrados a 45°** (cerca de 10,3 mm): vértices (88,5; 207,0)→(98,8; 217,3) e (325,3; 207,0)→(315,0; 217,3).
- Dois **recortes pequenos**: um na borda esquerda, em y 60,75 a 64,25 (ranhura de 1,5 mm de profundidade, com extremidades arredondadas), e um na borda inferior, em x 279,75 a 283,25 (também 1,5 mm).

### 7.2 Furos de fixação (posição exata)

| Furo | x | y | Tipo |
|---|---|---|---|
| H1 | 198,4 | 212,6 | 3,5 mm com ilha |
| H2 | 95,0 | 206,2 | 3,5 mm com ilha |
| H3 | 318,6 | 206,7 | 3,5 mm com ilha |
| H4 | 294,4 | 209,6 | 2,7 mm com ilha |
| H5 | 268,6 | 209,6 | 2,7 mm |
| H6 | 94,7 | 75,3 | 2,7 mm com ilha |
| H7 | 94,7 | 51,0 | 2,7 mm com ilha |
| H8 | 319,7 | 57,7 | 2,7 mm com ilha |

### 7.3 Conectores que **não podem se mover** (posição e rotação)

| Ref. | Função | x | y | Rot. |
|---|---|---|---|---|
| P1 | DE-9 de alimentação | 104,82 | 56,95 | −90° |
| T7 | RCA (borda esquerda, o de cima) | 96,02 | 88,16 | 90° |
| T2 | RCA de vídeo (MONITOR) | 96,02 | 119,79 | 90° |
| T3 | jack EAR | 94,11 | 144,55 | 90° |
| T4 | jack MIC | 94,11 | 157,48 | 90° |
| T5 | jack remoto B | 94,11 | 170,42 | 90° |
| T6 | jack remoto A | 94,11 | 183,35 | 90° |
| P2 | slot de expansão, 2×25 | 116,09 | 207,40 | 90° |
| P3 | teclado, 2×8 | 239,63 | 208,35 | −90° |
| P5 | conector P5 | 265,85 | 193,91 | 90° |
| J100 | DE-9 joystick | 275,80 | 199,72 | 0° |
| LS1 | alto-falante | 221,95 | 54,40 | 180° |
| Y1 | cristal 14,30244 MHz | 308,65 | 183,65 | 90° |

A "borda traseira" é a **borda esquerda** (x ≈ 94–105): P1, T7, T2, T3 a T6. O slot de expansão P2 e o teclado P3 ficam na borda inferior.

**Pergunta aberta:** o T7 (segundo RCA, y = 88) é resto do RF? Se não for usado, o lugar dele é um bom candidato para a saída RGB, já com furos prontos na borda traseira.

### 7.4 Área das DRAMs (livre depois da remoção)

Hoje, colunas de DIPs na horizontal (rotação 90°): U49, U48, U47, U46 em x ≈ 129,7 e U45, U44, U43, U42 em x ≈ 159,8 (y 64 a 106, passo ≈ 14 mm); os 153 (U34, U27, U22, U23) em x ≈ 191,7, mesmas linhas. Os jumpers J1 a J5 ficam em x 117–122, y 58–67 e J4 em (184,1; 56,8). Livre depois da retirada: **cerca de x 117 a 200 e y 50 a 115 mm**, onde vão a SRAM DIP-32 (largura 15,24 mm), os quatro 157 (no lugar dos 153, mesma coluna) e a CPLD TQFP100 (14 × 14 mm).

### 7.5 Canto superior direito (para o ATX)

É onde está mais apertado: U21 (261,6; 64,3), U52 (261,6; 78,2), U51 (261,5; 92,0), U4 (261,6; 105,8) numa coluna e U13 (295,9; 64,6), U25 (296,0; 78,3), U12 (295,9; 92,1), U11 (295,9; 106,0) em outra; mais C4, C1, C2, C5, C51, Q1, L1, R1, R8, R9, TP3/7/8/9/10, J13/J14 (319,6; 102,8 e 108,0), R16/R17 (322,1; 66,9 e 81,9) e o furo H8 (319,7; 57,7). O ATX 24 vias (Mini-Fit 2 × 12, cerca de 51 × 17 mm) cabe **na vertical junto à borda direita** (x ≈ 305 a 322, y ≈ 50 a 101), exigindo mover R16, R17, TP8, TP9, TP10 e J13/J14. O furo H8 é de fixação e **não se move**; o conector tem de desviar dele. As opções concretas saem quando a PCB nova estiver no editor, com a sua foto da placa para conferir a altura do conector contra o gabinete.
