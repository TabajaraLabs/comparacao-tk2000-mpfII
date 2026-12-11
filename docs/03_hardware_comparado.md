# Hardware comparado: Multitech MPF-II × Microdigital TK2000

| Item | MPF-II (Multitech, Taiwan, 1982) | TK2000 (Microdigital, Brasil, 1984; TK2000 II, 1985) |
|---|---|---|
| CPU | 6502 a 1,023 MHz | 6502 a ≈1,023 MHz (mesmo clock) |
| ROM | 16 KB: Monitor + BASIC (Applesoft modificado) | 16 KB: **mesma base**, BASIC em português (uma 27C128, U39, $C000–$FFFF) |
| RAM | 64 KB | 64 KB (DRAM; TK2000 II aceita +64/128 KB, ver `05_expansao_64k_128k.md`) |
| Vídeo | sem modo texto em hardware; texto desenhado por software (alta resolução monocromática/cor), 2 páginas ($2000 e $A000) | idem; chave de cor por $C050/$C051 |
| Gerador de caracteres | em ROM ($F200) | idem |
| Teclado | 8×? teclas, matriz varrida por $C000/$C010 | idem (teclado de membrana/mecânico conforme versão) |
| Som | alto-falante (toggle em $C030) | idem |
| Cassete | formato compatível com Apple II | idem, + dois motores controláveis (74LS259) |
| Impressora | porta paralela, strobe em $C058/$C059 | idem |
| Joystick/paddle | **não tem** | sim (leitura de $C064, disparo $C070) |
| Slot de expansão | conector de periféricos de 50 pinos (**não** compatível com os slots do Apple II) | P2, 50 pinos, mesma pinagem do MPF-II (IOSEL pino 1, EXTM pino 32…) |
| Disco | interface própria | interface Disk II própria (PROM de 256 bytes), adaptador na foto `hardware/fotos/adaptador_drive_tk2000.jpg` |
| Decodificação | PALs e TTL | PAL U41 (de Victor Trucco, versão de repo) gera IOSEL/ROM1_CS/CAS; 74LS138 (U50) gera EXT6/8/C/E |
| Registrador de chaves | 74LS259 | **74LS259 (U36)**: Q0 cor, Q1 motor A, Q2 página, Q3 motor B, Q4 strobe, Q5 MAP, Q7 D1 |
| Portas de E/S | 74LS244/273 | U24 (74LS273 saída do teclado), U17 (74LS244 entrada), U37 (toggles de cassete e alto-falante) |
| Alimentação | externa, +5 V/−5 V/+12 V | conector de fonte (foto `conector_fonte_tk2000.gif`) |

**Fontes:** manual do usuário do MPF-II (capítulos 1, 4, 5), manual técnico do TK2000 II, netlist da placa Rev. 3 (pasta `_analise_rev3` do projeto, resumido em `docs/anexos/TK2000_SRAM_levantamento_v1.07.md`) e esquema original da Microdigital (`hardware/esquemas/esquema-tk2000 Original Microdigital.pdf`, imagem). Os itens marcados com "?" ou sem fonte nas duas colunas não foram confirmados; **o esquema do MPF-II completo não estava disponível** no momento da redação (o usuário ainda o procurava).

## Conector de periféricos (50 pinos)

Os dois micros têm a mesma pinagem (confirmada comparando o manual do MPF-II com o esquema do TK2000): pino 1 `IOSEL`, A0–A15, R/W, pino 19 `EXT8`, pino 20 `EXTE`, `RDY`, `DMA`, `INT`/`NMI`/`IRQ`, +5 V, −5 V, +12 V, GND, `2M` (clock de 2 MHz, pino 37), `Ø1`, `Ø2` (pino 40), `EXTC`, `EXTM` (pino 32, desliga a RAM/ROM interna para periféricos), `SOUND IN` e D0–D7. **Não é o slot do Apple II**: uma placa Disk II da Apple não encaixa; as placas "Apple-like" precisam de adaptador.

## Diferenças de hardware que a ROM revela

1. Rotinas de paddle ($C271) e de motor de cassete ($EB7D) só existem no TK2000.
2. Só o TK2000 tem o código de teste de expansão (presente em ambas as ROMs, porém só útil com a placa de RAM extra).
3. As ROMs do teclado/vídeo/reset são as mesmas: as duas máquinas se comportam da mesma forma, exceto o texto do banner.
