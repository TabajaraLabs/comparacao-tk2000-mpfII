# Emuladores e como testar as ROMs

| Emulador | O que é | Local |
|---|---|---|
| **tk2000emu (fork)** | fork do emulador SDL2 da FBLabs, com um utilitário de linha de comando **sem janela** (`headless/tk2000cli`) usado para testes automáticos; GPL | `emuladores/tk2000-fork-src/` |
| **tk2000-master** | fonte original do emulador SDL2 (GPL) | `emuladores/tk2000-master_FBLabs_fonte.zip` |
| **TK2000 de Fábio Belavenuto** | emulador para Windows baseado no AppleWin (GPL), com ROM patchada e fontes das E/S (`src_io/`) | `emuladores/emulador_Fabio_Belavenuto/` |
| **MAME** (`mpf2`) | driver do MPF-II; de onde vem `rom/mpf_ii.rom` | `rom/mpf2_MAME.zip` |

## Teste de boot (resultado)

* A ROM do TK2000 foi executada no `tk2000cli` do fork: chega ao prompt `>` e aceita comandos digitados (verificado nesta sessão; `PRINT 22` responde `22`).
* Segundo o registro do projeto, a ROM do MPF-II embutida num `tk2000cli` de teste também chega ao prompt `>`, executa `PRINT 2+2` = 4 e tem o mesmo PC e número de ciclos que a do TK2000 no boot. **Não repeti esse teste nesta sessão** (precisa recompilar o emulador com a ROM trocada).
* **Limitação conhecida:** o emulador de Fábio **não implementa** os bancos de RAM extra ($C080–$C08B); o código está comentado em `tk_memoria.cpp`. A ROM dele também difere da original em 19 bytes (ver `02_diferencas_das_roms.md`).

## Uso do `tk2000cli`

```
tk2000cli --run-until ">" 3000 --type 'PRINT 22\r' --run-until "22" 3000 --regs --screen tela.ppm
```

Opções: `--run-ms N`, `--run-until "TEXTO" N`, `--type "TEXTO"` (`\r` = RETURN), `--peek ADDR LEN`, `--poke ADDR VAL`, `--regs`, `--screen FILE.ppm`, `--dump-ram FILE`, `--disk-rom FILE`, `--disk1/--disk2 FILE`, `--reset`. Veja `emuladores/tk2000-fork-src/LEIA-ME_tk2000emu_v1.06.md`.
