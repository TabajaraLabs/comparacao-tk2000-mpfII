# Expansão de memória de 64 K / 128 K do TK2000 (TK2000 II)

> **Escopo:** a expansão existe **somente no TK2000 II** (placa de 1985, folha de esquema TO112, 04/85). O MPF-II original não tem esse recurso. Fontes: manual técnico do TK2000 II (capítulo V.6, páginas 120–123), esquema da expansão (`hardware/esquemas/esquema_expansao_128K_TK2000II.jpg`), foto da versão de 64 K (`hardware/fotos/tk2000_com_expansao_de_64K.jpg`), a ROM do TK2000 e a análise `docs/anexos/TK2000_128K_vs_Saturn128_v2.md`.

## 1. Visão geral

* A memória principal do TK2000 é de 64 KB de RAM com a ROM/E-S sobreposta em $C000–$FFFF (ROM e E/S selecionáveis por $C05A/$C05B; ver `04_mapa_de_memoria_e_es.md`). Os 256 bytes de $C000–$C0FF são sempre E/S.
* A expansão acrescenta **64 KB (versão "64K") ou 128 KB (versão "128K")** de RAM numa **janela de 12 KB em $D000–$FFFF**, controlada por chaves de software em **$C080–$C08F**. É a mesma ideia do *Language Card* da Apple e da placa Saturn 128K: RAM extra paginada sobre a ROM, em bancos.
* Sem a expansão, esses endereços não fazem nada.

## 2. Organização da RAM extra

A janela de CPU de $D000–$FFFF tem 12 KB, mas cada bloco da expansão tem 16 KB. O manual descreve a organização assim:

* **Bloco de 16 KB** = 8 KB fixos em $E000–$FFFF + dois **bancos de 4 KB (A e B)** que se alternam, sobrepostos, em $D000–$DFFF ("banco 2"). Isto é exatamente o arranjo do Language Card (2 bancos de $D000).
* A versão de **64 KB tem 4 blocos** (A, B, C, D); a de **128 KB tem 8 blocos**. Na prática: 8 chips 4164 por fileira, uma fileira = 64 KB; a placa de 128 K tem 16 chips (U12–U27) e duas fileiras.
* Os primeiros 256 bytes da expansão não são utilizáveis (correspondem ao espaço de E/S $C000–$C0FF).

## 3. Os registradores ($C080–$C08F)

O manual (p. 122, tabela de gerenciamento do "bloco II") define, **sem exigir escrita**, por simples *acesso* (leitura ou escrita) ao endereço:

| Endereço | Leitura em $C100–$FFFF | Escrita em $C100–$FFFF | Banco de 4 KB ($D000) | Bloco de 16 KB |
|---|---|---|---|---|
| $C080 | memória principal (ROM) | memória principal | A | — |
| $C081 | **RAM** | **RAM**, se houver 2 acessos (1 acesso: RAM só leitura) | A | — |
| $C082 | **RAM** | protegida | A | — |
| $C083 | memória principal (ROM) | **RAM**, com 2 acessos | A | — |
| $C084 | — | — | — | seleciona **bloco A** |
| $C085 | — | — | — | bloco B |
| $C086 | — | — | — | bloco C |
| $C087 | — | — | — | bloco D |
| $C088–$C08B | idem $C080–$C083, respectivamente | | **B** | — |
| $C08C–$C08F | **reservados** para futuras expansões; não use | | | |

Notas do manual, resumidas:

1. **RAM escrita** só se obtém com **dois acessos seguidos** a $C081, $C083, $C089 ou $C08B. Com **um** acesso fica apenas RAM leitura.
2. **$C080 ou $C088**: memória principal (ROM/E-S/RAM do micro) para leitura e escrita.
3. **$C083 ou $C08B**: memória principal só para leitura na região $C100–$FFFF.
4. Os endereços $C084–$C087 só selecionam o bloco de 16 KB; **não alteram** o modo de operação nem o banco de 4 KB.

> **Fonte e limites:** a tabela transcreve a página 122 do manual técnico (imagem em `docs/anexos/TK2000_II_manual_tecnico_pag122_tabela_expansao.png`; os pontos da figura foram lidos linha a linha). É uma variação do Language Card: aqui $C081 liga RAM para leitura **e** escrita e $C083 liga escrita em RAM mantendo a leitura da ROM (no Language Card original é o contrário nos endereços ímpares). **Não foi testada em bancada nesta documentação.** Na versão de 128 K, o esquema mostra mais um bit de banco (8 blocos), mas o manual só descreve os 4 blocos A–D; o mapeamento dos blocos 5–8 **não está documentado** e deve ser confirmado na placa (na Saturn 128K os blocos 5–8 ficam em $C08C–$C08F, que o manual do TK2000 declara reservados).

## 4. Como a placa funciona (hardware)

Resumo da análise do esquema (detalhes e tabela de fios em `docs/anexos/TK2000_128K_vs_Saturn128_v2.md`):

* **U1 (74LS139)** decodifica $C080–$C08F; **U2 (74LS175)** guarda o estado (bits A0, A1, A3 no acesso); **U3/U4 (74LS74)** geram a habilitação de escrita (dois acessos) e guardam o bloco; **U5–U11** são lógica auxiliar (AND/OR/XOR/inversores).
* Em vez de usar o sinal INH da Apple, a placa **intercepta o sinal MAP** (saída do 74LS259 U36 para a PAL U41) e entrega à PAL um `RAMSEL'`; a PAL gera então o CAS como se fosse RAM. O CAS da primeira fileira de RAM da placa-mãe é desviado (`CASDISP`), e o CAS vai para a fileira da expansão.
* **A12'**: A12 invertido para alternar o 2º banco de $D000 (truque do Language Card).
* A instalação **não usa o conector P2**: são cerca de 40 fios soldados direto nos pinos de CIs da placa-mãe (RAS, WE, AX, 7 MHz, A0–A15 e dados da RAM), mais três cortes de trilha: U36-10→U41-12 (MAP), A12→U34-3 e o CAS da primeira fileira (pino 15 das DRAMs).
* Fotografias e esquema: `hardware/fotos/tk2000_com_expansao_de_64K.jpg`, `hardware/esquemas/esquema_expansao_128K_TK2000II.jpg`.

## 5. Como a ROM detecta a expansão

Duas rotinas da ROM do TK2000 tocam em $C088/$C080 (e **nenhuma outra** parte da ROM acessa $C08x):

* **$EC7B–$EC86** (inicialização do estado): `LDX #$FF / STX $C088` (seleciona memória principal, banco B) e zera os flags `$46`, `$47` e `$49`.
* **$EF3A–$EF77** (teste de presença): `LDA $C059 / LDA $C051`, grava **`$05` em `$C088`**, espera um instante e faz até 16 leituras de **`$C080`** comparando com `$05`; se bater, `$47` ← 1 (expansão presente), senão `$47` ← 0. Depois grava `$FF` em `$C088` (volta à memória principal), zera `$9FF0` e lê de volta; se `$9FF0` for diferente de zero usa `$9FF1/$9FF2` como ponteiro em `$D6/$D7` e guarda o valor em `$0435`.
* O flag `$47` é consultado por rotinas de teclado/entrada (`$EF8x`, tratamento do código `$90`) — a ROM só sabe **se** a expansão existe, não usa os bancos de RAM por conta própria no BASIC.

Não há, portanto, comando BASIC da ROM para a RAM extra. Ela é usada por programas (e pelo "TKDOS"/RAM-disk do TK2000 II) que manipulam $C080–$C08F diretamente.

## 6. Como usar (programação)

Convenções: todos os acessos abaixo são `LDA $C08x` (leitura inofensiva).

1. **Ler a RAM extra no lugar da ROM** (bloco A, banco A de 4 KB): `LDA $C084` (bloco A) e `LDA $C082` (RAM leitura, escrita protegida). A partir daí, `LDA $E000` lê a RAM, não a ROM.
2. **Ler e escrever na RAM extra**: dois acessos seguidos a `$C081` (`LDA $C081 / LDA $C081`).
3. **Ler a ROM mas escrever na RAM** (útil para copiar a ROM para a RAM extra): dois acessos a `$C083`.
4. **Trocar de bloco de 16 KB**: `LDA $C084…$C087`. O modo e o banco de 4 KB não mudam.
5. **Voltar à ROM**: `LDA $C080` (ou `$C088`): memória principal, leitura e escrita.
6. **Segundo banco de 4 KB em $D000**: use $C088–$C08B em vez de $C080–$C083.
7. **Cuidado com o código em execução**: não troque o modo enquanto o programa está rodando na região trocada. Execute a rotina de troca a partir da RAM baixa. A ROM do TK2000 também escreve em `$C088` (`STA $C088` em $EC7E, $EF4C e $EF5F); na placa original isso significa "memória principal, banco B".
8. **Teste de presença**: repita o procedimento de $EF3A (grave `$05` em `$C088`, leia `$C080` até 16 vezes). Se não voltar `$05`, não há expansão.

Exemplo (esboço) de preparação para usar o bloco A:

```
        LDA $C084        ; seleciona bloco A (16 KB)
        LDA $C081
        LDA $C081        ; RAM leitura + escrita (2 acessos)
        LDA #$00
        STA $06
        LDA #$D0
        STA $07          ; destino $D000
        ...              ; copiar dados
        LDA $C080        ; volta à ROM
```

> Este exemplo é **ilustrativo e não foi testado em hardware** (o emulador de Fábio Belavenuto, `tk_memoria.cpp`, mapeia $C080–$C08B para uma rotina que ainda não implementa os bancos: o código de paginação está comentado). Antes de depender dele, teste em uma placa real.

## 7. Pontos em aberto

* Codificação exata dos bits de banco para os blocos 5–8 da versão de 128 K.
* Qual dos acessos é descartado/validado pelo U3/U4 (dois acessos a $C081/$C083/$C089/$C08B, como no Language Card).
* Como a leitura de $C080 devolve o valor gravado em $C088 no teste de presença da ROM (provável efeito de barramento flutuante ou de um latch na placa).
* Compatibilidade com a Saturn 128K via adaptador P2→slot (análise no anexo).
