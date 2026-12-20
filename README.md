# MPF-II × TK2000 — referência comparativa

Documentação, desmontagem das ROMs e comparação de hardware dos micros **Multitech MPF-II** (1982) e **Microdigital TK2000 / TK2000 II** (1984/85, Brasil). Mantido por **TabajaraLabs** ([tabalabs.com.br](https://tabalabs.com.br)).

## Resultado em uma frase

As duas ROMs de 16 KB são **95,7 % idênticas** (706 bytes diferentes em 23 regiões); o TK2000 acrescenta mini-assembler, `SOUND`, `PDL` e `MOTOR`, troca `PR#`/`IN#`/`FLASH` por `DSK`/`ASS`/`SOUND` e traduz as mensagens do BASIC para o português.

## Índice

| Documento | Conteúdo |
|---|---|
| [docs/01_visao_geral.md](docs/01_visao_geral.md) | contexto e resumo |
| [docs/02_diferencas_das_roms.md](docs/02_diferencas_das_roms.md) | **lista completa das 23 regiões** de diferença |
| [docs/03_hardware_comparado.md](docs/03_hardware_comparado.md) | hardware dos dois micros |
| [docs/04_mapa_de_memoria_e_es.md](docs/04_mapa_de_memoria_e_es.md) | mapa de memória e de E/S |
| [docs/05_expansao_64k_128k.md](docs/05_expansao_64k_128k.md) | **expansão de 64/128 KB do TK2000 II e como usá-la** |
| [docs/06_emuladores.md](docs/06_emuladores.md) | emuladores e testes |
| [docs/07_referencias_e_creditos.md](docs/07_referencias_e_creditos.md) | créditos e fontes |
| [disasm/mpf2_v1.01.s](disasm/mpf2_v1.01.s), [disasm/tk2000_v1.01.s](disasm/tk2000_v1.01.s) | desmontagens (ca65) |

Cada `.md` tem o `.pdf` correspondente na mesma pasta.

## Estrutura

```
rom/         ROMs (MPF-II, TK2000, ROM patchada do emulador) + MD5SUMS
disasm/      desmontagens .s + rom.cfg (ld65)
tools/       a6502.py, gen_disasm.py, rom_diff.py e as especificações (specs/)
docs/        documentos (+ anexos)
hardware/    esquemas e fotos
emuladores/  emuladores e fontes
```

## Verificar

Requer `ca65`/`ld65` ([cc65](https://cc65.github.io/)) e Python 3:

```
make verify    # remonta as duas desmontagens e compara byte a byte com rom/*.rom
make diff      # lista as regiões diferentes entre as ROMs
make regen     # regenera as desmontagens a partir das ROMs + tools/specs
```

## Avisos

* Cobertura da desmontagem: ≈80 % de código. Comentários detalhados só nas diferenças e nas rotinas específicas; o interpretador herdado do Applesoft tem nomes, não comentários linha a linha.
* Pontos "a confirmar" estão marcados nos documentos (por exemplo, o vetor de `DSK`, o comando `LM` e o mapeamento dos blocos 5–8 da expansão de 128 KB).
* Veja `NOTICE.md` sobre direitos autorais das ROMs, manuais e esquemas.

## Licença

Conteúdo original sob **CC BY‑NC 4.0**: uso livre, inclusive em outros projetos, **desde que citada a origem (Tabajara Labs)** e **sem fins comerciais**. Detalhes em [`LICENCA.md`](LICENCA.md); texto legal em `LICENSE`. Material de terceiros mantém as licenças originais.
