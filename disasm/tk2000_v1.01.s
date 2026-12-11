; ============================================================================
; ROM do TK2000 (Microdigital, 1984/85), 16 KB em $C000-$FFFF - arquivo rom/TK2000-I-II.rom
; MD5 d22a17fe5f0ee222a3efe843c79494c3
; Desmontagem gerada por tools/gen_disasm.py; reconstroi a ROM byte a byte (make verify).
; Nomes de simbolos: Fabio Belavenuto (TK2000.sym). Enderecos de E/S: ver docs/04_mapa_de_memoria_e_es.md
; Diferencas em relacao ao MPF-II marcadas com "[DIF]": ver docs/02_diferencas_das_roms.md
; ============================================================================
        .setcpu "6502"
        .feature labels_without_colons

; ---- Enderecos conhecidos (page zero, vetores, chaves de E/S) ----
TXTTAB       = $67    ; simbolo de Fabio Belavenuto (TK2000.sym)
VARTAB       = $69    ; simbolo de Fabio Belavenuto (TK2000.sym)
ARYTAB       = $6B    ; simbolo de Fabio Belavenuto (TK2000.sym)
STREND       = $6D    ; simbolo de Fabio Belavenuto (TK2000.sym)
FRETOP       = $6F    ; simbolo de Fabio Belavenuto (TK2000.sym)
MEMSIZ       = $73    ; simbolo de Fabio Belavenuto (TK2000.sym)
CURLIN       = $75    ; simbolo de Fabio Belavenuto (TK2000.sym)
OLDLIN       = $77    ; simbolo de Fabio Belavenuto (TK2000.sym)
OLDTXT       = $79    ; simbolo de Fabio Belavenuto (TK2000.sym)
DATLIN       = $7B    ; simbolo de Fabio Belavenuto (TK2000.sym)
DATPTR       = $7D    ; simbolo de Fabio Belavenuto (TK2000.sym)
INPPTR       = $7F    ; simbolo de Fabio Belavenuto (TK2000.sym)
PRGEND       = $AF    ; simbolo de Fabio Belavenuto (TK2000.sym)
CHRGET       = $B1    ; simbolo de Fabio Belavenuto (TK2000.sym)
CHRGOT       = $B7    ; simbolo de Fabio Belavenuto (TK2000.sym)
BUFIN        = $0200  ; simbolo de Fabio Belavenuto (TK2000.sym)
SOFTEVL      = $03F2  ; simbolo de Fabio Belavenuto (TK2000.sym)
SOFTEVH      = $03F3  ; simbolo de Fabio Belavenuto (TK2000.sym)
PWREDUP      = $03F4  ; simbolo de Fabio Belavenuto (TK2000.sym)
AMPER        = $03F5  ; simbolo de Fabio Belavenuto (TK2000.sym)
TK2000       = $03F8  ; simbolo de Fabio Belavenuto (TK2000.sym)
NMI          = $03FB  ; simbolo de Fabio Belavenuto (TK2000.sym)
BRKVL        = $03FD  ; simbolo de Fabio Belavenuto (TK2000.sym)
IRQLOCL      = $03FE  ; simbolo de Fabio Belavenuto (TK2000.sym)

; ---- Entradas no meio de instrucao (truque "BIT": o mesmo byte e operando de uma e opcode de outra) ----
LCE45        = LCE43+2
LCE7F        = LCE7E+1
LCF0E        = LCF0D+1
LD0AE        = LD0AD+1
LD1C7        = LD1C6+1
CHKOPN       = LD1E2+1
LD1E6        = LD1E5+1
LD288        = LD287+1
LD628        = LD627+1
LDD35        = LDD34+1
MOV1F        = LDE3A+1
FOUT         = LE042+1
LE8D9        = LE8D8+1
LF4E6        = LF4E5+1

        .org $C000

LC000:
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C000 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C008 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C010 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C018 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C020 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C028 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C030 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C038 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C040 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C048 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C050 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C058 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C060 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C068 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C070 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C078 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C080 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C088 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C090 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C098 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0A0 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0A8 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0B0 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0B8 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0C0 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0C8 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0D0 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0D8 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0E0 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0E8 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0F0 |........|
        .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF         ; C0F8 |........|

; ----------------------------------------------------------------------------
; [DIF] $C100-$C28C: codigo exclusivo do TK2000 (no MPF-II esta area e $FF): mini-assembler, SOUND, PDL
; ----------------------------------------------------------------------------

; ............................................................................
; [DIF] Mini-assembler (bloco exclusivo do TK2000)
; Parente do mini-assembler do Integer BASIC da Apple; usa as tabelas de mnemonicos FMT1/FMT2/CHAR1/CHAR2/MNEML/MNEMR em $F962-$FA3F.
; ............................................................................
LC100:
        sbc #$81                   ; C100 E9 81   
        lsr a                      ; C102 4A      
        bne LC119                  ; C103 D0 14   
        ldy $3F                    ; C105 A4 3F   
        ldx $3E                    ; C107 A6 3E   
        bne LC10C                  ; C109 D0 01   
        dey                        ; C10B 88      
LC10C:
        dex                        ; C10C CA      
        txa                        ; C10D 8A      
        clc                        ; C10E 18      
        sbc $3A                    ; C10F E5 3A   
        sta $3E                    ; C111 85 3E   
        bpl LC116                  ; C113 10 01   
        iny                        ; C115 C8      
LC116:
        tya                        ; C116 98      
        sbc $3B                    ; C117 E5 3B   
LC119:
        bne LC186                  ; C119 D0 6B   
LC11B:
        ldy $2F                    ; C11B A4 2F   
LC11D:
        lda a:$003D,y              ; C11D B9 3D 00
        sta ($3A),y                ; C120 91 3A   
        dey                        ; C122 88      
        bpl LC11D                  ; C123 10 F8    ; laco (volta)
        jsr LFC23                  ; C125 20 23 FC
        jsr LFC23                  ; C128 20 23 FC
        jsr LF8D0                  ; C12B 20 D0 F8
        jsr LF953                  ; C12E 20 53 F9
        sty $3B                    ; C131 84 3B   
        sta $3A                    ; C133 85 3A   
        jmp LC195                  ; C135 4C 95 C1
LC138:
        jsr LEE88                  ; C138 20 88 EE
        ldy $34                    ; C13B A4 34   
LC13D:
        jsr GETNUM                 ; C13D 20 AA FF
        sty $34                    ; C140 84 34   
        ldy #$17                   ; C142 A0 17   
LC144:
        dey                        ; C144 88      
        bmi LC192                  ; C145 30 4B   
        cmp CHRTBL,y               ; C147 D9 CA FF
        bne LC144                  ; C14A D0 F8    ; laco (volta)
        cpy #$15                   ; C14C C0 15   
        bne LC138                  ; C14E D0 E8    ; laco (volta)
        lda $31                    ; C150 A5 31   
        ldy #$00                   ; C152 A0 00   
        dec $34                    ; C154 C6 34   
        jsr LFE00                  ; C156 20 00 FE
        jmp LC195                  ; C159 4C 95 C1
LC15C:
        lda $3D                    ; C15C A5 3D   
        jsr LF891                  ; C15E 20 91 F8
        tax                        ; C161 AA      
        lda MNEMR,x                ; C162 BD 00 FA
        cmp $42                    ; C165 C5 42   
        bne LC17C                  ; C167 D0 13   
        lda MNEML,x                ; C169 BD C0 F9
        cmp $43                    ; C16C C5 43   
        bne LC17C                  ; C16E D0 0C   
        lda $44                    ; C170 A5 44   
        ldy $2E                    ; C172 A4 2E   
        cpy #$9D                   ; C174 C0 9D   
        beq LC100                  ; C176 F0 88    ; laco (volta)
        cmp $2E                    ; C178 C5 2E   
        beq LC11B                  ; C17A F0 9F    ; laco (volta)
LC17C:
        dec $3D                    ; C17C C6 3D   
        bne LC15C                  ; C17E D0 DC    ; laco (volta)
        inc $44                    ; C180 E6 44   
        dec $35                    ; C182 C6 35   
        beq LC15C                  ; C184 F0 D6    ; laco (volta)
LC186:
        ldy $34                    ; C186 A4 34   
LC188:
        tya                        ; C188 98      
        tax                        ; C189 AA      
        jsr PRBL2                  ; C18A 20 4A F9
        lda #$DE                   ; C18D A9 DE    ; "^" (c/ bit 7)
        jsr COUT                   ; C18F 20 ED FD

; ............................................................................
; [DIF] Entrada do mini-assembler (comando ASS)
; Toca o sino, usa "!" ($A1) como prompt e le a linha com GETLNZ.
; ............................................................................
LC192:
        jsr BELL                   ; C192 20 3A FF
LC195:
        lda #$A1                   ; C195 A9 A1    ; "!" (c/ bit 7)
        sta $33                    ; C197 85 33   
        jsr GETLNZ                 ; C199 20 67 FD
        jsr LEEE9                  ; C19C 20 E9 EE
        lda BUFIN                  ; C19F AD 00 02
        cmp #$A0                   ; C1A2 C9 A0    ; " " (c/ bit 7)
        beq LC1B9                  ; C1A4 F0 13   
        iny                        ; C1A6 C8      
        cmp #$A4                   ; C1A7 C9 A4    ; "$" (c/ bit 7)
        beq LC13D                  ; C1A9 F0 92    ; laco (volta)
        dey                        ; C1AB 88      
        jsr GETNUM                 ; C1AC 20 AA FF
        cmp #$93                   ; C1AF C9 93   
LC1B1:
        bne LC188                  ; C1B1 D0 D5    ; laco (volta)
        txa                        ; C1B3 8A      
        beq LC188                  ; C1B4 F0 D2    ; laco (volta)
        jsr LFE78                  ; C1B6 20 78 FE
LC1B9:
        lda #$03                   ; C1B9 A9 03   
        sta $3D                    ; C1BB 85 3D   
LC1BD:
        jsr LC234                  ; C1BD 20 34 C2
        asl a                      ; C1C0 0A      
        sbc #$BE                   ; C1C1 E9 BE    ; ">" (c/ bit 7)
        cmp #$C2                   ; C1C3 C9 C2    ; "B" (c/ bit 7)
        bcc LC188                  ; C1C5 90 C1    ; laco (volta)
        asl a                      ; C1C7 0A      
        asl a                      ; C1C8 0A      
        ldx #$04                   ; C1C9 A2 04   
LC1CB:
        asl a                      ; C1CB 0A      
        rol $42                    ; C1CC 26 42   
        rol $43                    ; C1CE 26 43   
        dex                        ; C1D0 CA      
        bpl LC1CB                  ; C1D1 10 F8    ; laco (volta)
        dec $3D                    ; C1D3 C6 3D   
        beq LC1CB                  ; C1D5 F0 F4    ; laco (volta)
        bpl LC1BD                  ; C1D7 10 E4    ; laco (volta)
        ldx #$05                   ; C1D9 A2 05   
LC1DB:
        jsr LC234                  ; C1DB 20 34 C2
        sty $34                    ; C1DE 84 34   
        cmp CHAR1,x                ; C1E0 DD B4 F9
        bne LC1F8                  ; C1E3 D0 13   
        jsr LC234                  ; C1E5 20 34 C2
        cmp CHAR2,x                ; C1E8 DD BA F9
        beq LC1FA                  ; C1EB F0 0D   
        lda CHAR2,x                ; C1ED BD BA F9
        beq LC1F9                  ; C1F0 F0 07   
        cmp #$A4                   ; C1F2 C9 A4    ; "$" (c/ bit 7)
        beq LC1F9                  ; C1F4 F0 03   
        ldy $34                    ; C1F6 A4 34   
LC1F8:
        clc                        ; C1F8 18      
LC1F9:
        dey                        ; C1F9 88      
LC1FA:
        rol $44                    ; C1FA 26 44   
        cpx #$03                   ; C1FC E0 03   
        bne LC20D                  ; C1FE D0 0D   
LC200:
        jsr GETNUM                 ; C200 20 AA FF
        lda $3F                    ; C203 A5 3F   
        beq LC208                  ; C205 F0 01   
        inx                        ; C207 E8      
LC208:
        stx $35                    ; C208 86 35   
        ldx #$03                   ; C20A A2 03   
        dey                        ; C20C 88      
LC20D:
        stx $3D                    ; C20D 86 3D   
        dex                        ; C20F CA      
        bpl LC1DB                  ; C210 10 C9    ; laco (volta)
        lda $44                    ; C212 A5 44   
        asl a                      ; C214 0A      
        asl a                      ; C215 0A      
        ora $35                    ; C216 05 35   
        cmp #$20                   ; C218 C9 20    ; " "
        bcs LC222                  ; C21A B0 06   
        ldx $35                    ; C21C A6 35   
        beq LC222                  ; C21E F0 02   
        ora #$80                   ; C220 09 80   
LC222:
        sta $44                    ; C222 85 44   
        sty $34                    ; C224 84 34   
        lda BUFIN,y                ; C226 B9 00 02
        cmp #$BB                   ; C229 C9 BB    ; ";" (c/ bit 7)
        beq LC231                  ; C22B F0 04   
        cmp #$8D                   ; C22D C9 8D   
        bne LC1B1                  ; C22F D0 80    ; laco (volta)
LC231:
        jmp LC15C                  ; C231 4C 5C C1
LC234:
        lda BUFIN,y                ; C234 B9 00 02
        iny                        ; C237 C8      
        cmp #$A0                   ; C238 C9 A0    ; " " (c/ bit 7)
        beq LC234                  ; C23A F0 F8    ; laco (volta)
        rts                        ; C23C 60      
        .byte $FF,$FF,$FF                             ; C23D |...|

; ............................................................................
; [DIF] SOUND freq,duracao
; Avalia dois bytes e bate no alto-falante ($C030) em laco. Substitui o token FLASH do Applesoft.
; ............................................................................
LC240:
        jsr GTBYT                  ; C240 20 12 DA
        stx $40                    ; C243 86 40   
        lda #$2C                   ; C245 A9 2C    ; ","
        jsr LD1E8                  ; C247 20 E8 D1
        jsr GTBYT                  ; C24A 20 12 DA
        stx $41                    ; C24D 86 41   
LC24F:
        lda $C030                  ; C24F AD 30 C0 ; E/S $C030 (leitura): inverte o alto-falante
LC252:
        dey                        ; C252 88      
        bne LC25A                  ; C253 D0 05   
        dec a:$0041                ; C255 CE 41 00
        beq LC263                  ; C258 F0 09   
LC25A:
        dex                        ; C25A CA      
        bne LC252                  ; C25B D0 F5    ; laco (volta)
        ldx a:$0040                ; C25D AE 40 00
        jmp LC24F                  ; C260 4C 4F C2
LC263:
        jsr CHRGOT                 ; C263 20 B7 00
        cmp #$C1                   ; C266 C9 C1    ; "A" (c/ bit 7)
        beq LC26B                  ; C268 F0 01   
        rts                        ; C26A 60      
LC26B:
        jsr CHRGET                 ; C26B 20 B1 00
        jmp LC240                  ; C26E 4C 40 C2 ; [DIF] SOUND freq,duracao

; ............................................................................
; [DIF] PDL(n)
; Dispara $C070, conta ate $C064+X ficar com bit 7 baixo e devolve o valor. O MPF-II nao tem interface de paddle.
; ............................................................................
        jsr CONINT                 ; C271 20 15 DA
        lda $C070                  ; C274 AD 70 C0 ; E/S $C070 (leitura): dispara o temporizador dos paddles / entrada de cassete
        ldy #$00                   ; C277 A0 00   
        nop                        ; C279 EA      
        nop                        ; C27A EA      
LC27B:
        lda $C064,x                ; C27B BD 64 C0 ; E/S $C064 (leitura): leitura de paddle/joystick (TK2000; o MPF-II nao tem)
        bpl LC284                  ; C27E 10 04   
        iny                        ; C280 C8      
        bne LC27B                  ; C281 D0 F8    ; laco (volta)
        dey                        ; C283 88      
LC284:
        jmp SNGFLT                 ; C284 4C 1B D6
        .byte $B0,$B0,$B0,$B2,$CB,$D4                 ; C287 |0002KT|
        txa                        ; C28D 8A      
        jsr LFBF5                  ; C28E 20 F5 FB
        jsr LFC73                  ; C291 20 73 FC
        lda $08                    ; C294 A5 08   
        sta $80                    ; C296 85 80   
        lda $09                    ; C298 A5 09   
        sta $81                    ; C29A 85 81   
        clc                        ; C29C 18      
        lda $84                    ; C29D A5 84   
        asl a                      ; C29F 0A      
        asl a                      ; C2A0 0A      
        adc $81                    ; C2A1 65 81   
        sta $81                    ; C2A3 85 81   
        rts                        ; C2A5 60      
        .byte $FF,$FF                                 ; C2A6 |..|
LC2A8:
        lda $47                    ; C2A8 A5 47   
        beq LC2AF                  ; C2AA F0 03   
        jmp $0800                  ; C2AC 4C 00 08
LC2AF:
        lda $0435                  ; C2AF AD 35 04
LC2B2:
        cmp #$02                   ; C2B2 C9 02   
        bmi LC2C1                  ; C2B4 30 0B   
        cmp #$02                   ; C2B6 C9 02   
        beq LC2C9                  ; C2B8 F0 0F   
        cmp #$03                   ; C2BA C9 03   
        bne LC2C2                  ; C2BC D0 04   
LC2BE:
        sta a:$0046                ; C2BE 8D 46 00
LC2C1:
        rts                        ; C2C1 60      
LC2C2:
        cmp #$04                   ; C2C2 C9 04   
        bne LC2C9                  ; C2C4 D0 03   
        jmp LC2BE                  ; C2C6 4C BE C2
LC2C9:
        jmp ($00D6)                ; C2C9 6C D6 00
        .byte $FF,$FF,$FF,$FF                         ; C2CC |....|
LC2D0:
        jmp LE442                  ; C2D0 4C 42 E4
        .byte $4C,$2B,$C7                             ; C2D3 |L+G|

; ----------------------------------------------------------------------------
; Tabela de despacho das instrucoes BASIC (endereco-1, usada por RTS)
; ----------------------------------------------------------------------------
CMDTABL:
        .word $CB94        ; C2D6: 94 CB ; -> $CB95
        .word $CA7F        ; C2D8: 7F CA ; -> $CA80
        .word $D020        ; C2DA: 20 D0 ; -> $D021
        .word DATA-1       ; C2DC: B9 CC ; -> DATA
        .word $CED6        ; C2DE: D6 CE ; -> $CED7
        .word $E691        ; C2E0: 91 E6 ; -> $E692
        .word $D2F8        ; C2E2: F8 D2 ; -> $D2F9
        .word $CF06        ; C2E4: 06 CF ; -> $CF07
        .word $E6F8        ; C2E6: F8 E6 ; -> $E6F9
        .word $E702        ; C2E8: 02 E7 ; -> $E703
        .word LC100-1      ; C2EA: FF C0 ; -> LC100
        .word LC192-1      ; C2EC: 91 C1 ; -> LC192
        .word $E535        ; C2EE: 35 E5 ; -> $E536
        .word $E578        ; C2F0: 78 E5 ; -> $E579
        .word HLIN-1       ; C2F2: 85 E5 ; -> HLIN
        .word $E594        ; C2F4: 94 E5 ; -> $E595
        .word HGR2-1       ; C2F6: 47 E7 ; -> HGR2
        .word $E75A        ; C2F8: 5A E7 ; -> $E75B
        .word $EA69        ; C2FA: 69 EA ; -> $EA6A
        .word HPLOT-1      ; C2FC: 7D EA ; -> HPLOT
        .word DRAW-1       ; C2FE: E8 EA ; -> DRAW
        .word XDRAW-1      ; C300: EE EA ; -> XDRAW
        .word $EB66        ; C302: 66 EB ; -> $EB67
        .word LFC58-1      ; C304: 57 FC ; -> LFC58
        .word $EAA0        ; C306: A0 EA ; -> $EAA1
        .word $EAA6        ; C308: A6 EA ; -> $EAA7
        .word SHLOAD-1     ; C30A: F4 EA ; -> SHLOAD
        .word $E5D3        ; C30C: D3 E5 ; -> $E5D4
        .word $E5D5        ; C30E: D5 E5 ; -> $E5D6
        .word LE5DA-1      ; C310: D9 E5 ; -> LE5DA
        .word $E5DC        ; C312: DC E5 ; -> $E5DD
        .word LC240-1      ; C314: 3F C2 ; -> LC240
        .word $E5A2        ; C316: A2 E5 ; -> $E5A3
        .word $CC8F        ; C318: 8F CC ; -> $CC90
        .word $E5BC        ; C31A: BC E5 ; -> $E5BD
        .word $E5E6        ; C31C: E6 E5 ; -> $E5E7
        .word $E606        ; C31E: 06 E6 ; -> $E607
        .word $E62B        ; C320: 2B E6 ; -> $E62C
        .word RESUME-1     ; C322: 78 E6 ; -> RESUME
        .word $E72B        ; C324: 2B E7 ; -> $E72C
        .word $E70E        ; C326: 0E E7 ; -> $E70F
        .word $E5C8        ; C328: C8 E5 ; -> $E5C9
        .word LET-1        ; C32A: 6A CD ; -> LET
        .word GOTO-1       ; C32C: 62 CC ; -> GOTO
        .word RUN-1        ; C32E: 36 CC ; -> RUN
        .word $CCED        ; C330: ED CC ; -> $CCEE
        .word RESTORE-1    ; C332: 68 CB ; -> RESTORE
        .word $03F4        ; C334: F4 03
        .word $CC45        ; C336: 45 CC ; -> $CC46
        .word $CC8F        ; C338: 8F CC ; -> $CC90
        .word $CD00        ; C33A: 00 CD ; -> $CD01
        .word $CB92        ; C33C: 92 CB ; -> $CB93
        .word $CD10        ; C33E: 10 CD ; -> $CD11
        .word $DA9D        ; C340: 9D DA ; -> $DA9E
        .word $EB91        ; C342: 91 EB ; -> $EB92
        .word $EBC3        ; C344: C3 EB ; -> $EBC4
        .word $D62C        ; C346: 2C D6 ; -> $D62D
        .word $DA94        ; C348: 94 DA ; -> $DA95
        .word $CDF9        ; C34A: F9 CD ; -> $CDFA
        .word CONT-1       ; C34C: BA CB ; -> CONT
        .word $C9BB        ; C34E: BB C9 ; -> $C9BC
        .word $C980        ; C350: 80 C9 ; -> $C981
        .word $CEC4        ; C352: C4 CE ; -> $CEC5
        .word $C95F        ; C354: 5F C9 ; -> $C960

; ----------------------------------------------------------------------------
; Tabela de despacho das funcoes (enderecos exatos)
; ----------------------------------------------------------------------------
        .word SNG          ; C356: AA DE ; -> SNG
        .word INT          ; C358: 3D DF ; -> INT
        .word ABS          ; C35A: C9 DE ; -> ABS
        .word $000A        ; C35C: 0A 00
        .word $D5F8        ; C35E: F8 D5 ; -> $D5F8
        .word ERROR        ; C360: 01 C7 ; -> ERROR
        .word $C270        ; C362: 70 C2
        .word $D619        ; C364: 19 D6 ; -> $D619
        .word SQR          ; C366: A7 E1 ; -> SQR
        .word RND          ; C368: C8 E2 ; -> RND
        .word LOG          ; C36A: 5B DC ; -> LOG
        .word EXP          ; C36C: 23 E2 ; -> EXP
        .word $E304        ; C36E: 04 E3 ; -> $E304
        .word LE30B        ; C370: 0B E3 ; -> LE30B
        .word TAN          ; C372: 54 E3 ; -> TAN
        .word ATN          ; C374: B8 E3 ; -> ATN
        .word $DA7E        ; C376: 7E DA ; -> $DA7E
        .word $D9F0        ; C378: F0 D9 ; -> $D9F0
        .word $D6DF        ; C37A: DF D6 ; -> $D6DF
        .word $DA21        ; C37C: 21 DA ; -> $DA21
        .word $D9FF        ; C37E: FF D9 ; -> $D9FF
        .word $D960        ; C380: 60 D9 ; -> $D960
        .word $D974        ; C382: 74 D9 ; -> $D974
        .word $D9A0        ; C384: A0 D9 ; -> $D9A0
        .word $D9AB        ; C386: AB D9 ; -> $D9AB

; ----------------------------------------------------------------------------
; [DIF] Vetores dos comandos extras (apos MID$): LM, MOTOR, TK2000, MP, MA
; ----------------------------------------------------------------------------
        .byte $60,$FF,$7C,$EB,$F7,$03,$F7,$EB         ; C388 |`.|kw.wk|
        .byte $FF,$EB                                 ; C390 |.k|

; ----------------------------------------------------------------------------
; Tabela de operadores aritmeticos (prioridade + endereco-1)
; ----------------------------------------------------------------------------
MATHBL:
        .byte $79                                ; C392 prioridade do operador
        .word FADDT-1      ; C393 -> FADDT
        .byte $79                                ; C395 prioridade do operador
        .word FSUBT-1      ; C396 -> FSUBT
        .byte $7B                                ; C398 prioridade do operador
        .word FMULTT-1     ; C399 -> FMULTT
        .byte $7B                                ; C39B prioridade do operador
        .word FDIVT-1      ; C39C -> FDIVT
        .byte $7D                                ; C39E prioridade do operador
        .word FPWRT-1      ; C39F -> FPWRT
        .byte $50                                ; C3A1 prioridade do operador
        .word $D27C        ; C3A2 -> $D27D
        .byte $46                                ; C3A4 prioridade do operador
        .word $D276        ; C3A5 -> $D277
        .byte $7F                                ; C3A7 prioridade do operador
        .word NEGOP-1      ; C3A8 -> NEGOP
        .byte $7F                                ; C3AA prioridade do operador
        .word $D1BF        ; C3AB -> $D1C0
        .byte $64                                ; C3AD prioridade do operador
        .word $D28C        ; C3AE -> $D28D

; ----------------------------------------------------------------------------
; Palavras-chave do BASIC (ultimo caractere com bit 7 ligado)
; ----------------------------------------------------------------------------
TOKTABL:
        .byte "EN", 'D'|$80      ; C3B0 "END"
        .byte "FO", 'R'|$80      ; C3B3 "FOR"
        .byte "NEX", 'T'|$80      ; C3B6 "NEXT"
        .byte "DAT", 'A'|$80      ; C3BA "DATA"
        .byte "INPU", 'T'|$80      ; C3BE "INPUT"
        .byte "DE", 'L'|$80      ; C3C3 "DEL"
        .byte "DI", 'M'|$80      ; C3C6 "DIM"
        .byte "REA", 'D'|$80      ; C3C9 "READ"
        .byte "G", 'R'|$80      ; C3CD "GR"
        .byte "TEX", 'T'|$80      ; C3CF "TEXT"
        .byte "DS", 'K'|$80      ; C3D3 "DSK"
        .byte "AS", 'S'|$80      ; C3D6 "ASS"
        .byte "CAL", 'L'|$80      ; C3D9 "CALL"
        .byte "PLO", 'T'|$80      ; C3DD "PLOT"
        .byte "HLI", 'N'|$80      ; C3E1 "HLIN"
        .byte "VLI", 'N'|$80      ; C3E5 "VLIN"
        .byte "HGR", '2'|$80      ; C3E9 "HGR2"
        .byte "HG", 'R'|$80      ; C3ED "HGR"
        .byte "HCOLO", 'R'|$80      ; C3F0 "HCOLOR"
        .byte "HPLO", 'T'|$80      ; C3F6 "HPLOT"
        .byte "DRA", 'W'|$80      ; C3FB "DRAW"
        .byte "XDRA", 'W'|$80      ; C3FF "XDRAW"
        .byte "HTA", 'B'|$80      ; C404 "HTAB"
        .byte "HOM", 'E'|$80      ; C408 "HOME"
        .byte "ROT", '='|$80      ; C40C "ROT="
        .byte "SCALE", '='|$80      ; C410 "SCALE="
        .byte "SHLOA", 'D'|$80      ; C416 "SHLOAD"
        .byte "TRAC", 'E'|$80      ; C41C "TRACE"
        .byte "NOTRAC", 'E'|$80      ; C421 "NOTRACE"
        .byte "NORMA", 'L'|$80      ; C428 "NORMAL"
        .byte "INVERS", 'E'|$80      ; C42E "INVERSE"
        .byte "SOUN", 'D'|$80      ; C435 "SOUND"
        .byte "COLO", 'R'|$80      ; C43A "COLOR"
        .byte "PO", 'P'|$80      ; C43F "POP"
        .byte "VTA", 'B'|$80      ; C442 "VTAB"
        .byte "HIMEM", ':'|$80      ; C446 "HIMEM:"
        .byte "LOMEM", ':'|$80      ; C44C "LOMEM:"
        .byte "ONER", 'R'|$80      ; C452 "ONERR"
        .byte "RESUM", 'E'|$80      ; C457 "RESUME"
        .byte "RECAL", 'L'|$80      ; C45D "RECALL"
        .byte "STOR", 'E'|$80      ; C463 "STORE"
        .byte "SPEED", '='|$80      ; C468 "SPEED="
        .byte "LE", 'T'|$80      ; C46E "LET"
        .byte "GOT", 'O'|$80      ; C471 "GOTO"
        .byte "RU", 'N'|$80      ; C475 "RUN"
        .byte "I", 'F'|$80      ; C478 "IF"
        .byte "RESTOR", 'E'|$80      ; C47A "RESTORE"
        .byte '&'|$80      ; C481 "&"
        .byte "GOSU", 'B'|$80      ; C482 "GOSUB"
        .byte "RETUR", 'N'|$80      ; C487 "RETURN"
        .byte "RE", 'M'|$80      ; C48D "REM"
        .byte "STO", 'P'|$80      ; C490 "STOP"
        .byte "O", 'N'|$80      ; C494 "ON"
        .byte "WAI", 'T'|$80      ; C496 "WAIT"
        .byte "LOA", 'D'|$80      ; C49A "LOAD"
        .byte "SAV", 'E'|$80      ; C49E "SAVE"
        .byte "DE", 'F'|$80      ; C4A2 "DEF"
        .byte "POK", 'E'|$80      ; C4A5 "POKE"
        .byte "PRIN", 'T'|$80      ; C4A9 "PRINT"
        .byte "CON", 'T'|$80      ; C4AE "CONT"
        .byte "LIS", 'T'|$80      ; C4B2 "LIST"
        .byte "CLEA", 'R'|$80      ; C4B6 "CLEAR"
        .byte "GE", 'T'|$80      ; C4BB "GET"
        .byte "NE", 'W'|$80      ; C4BE "NEW"
        .byte "TAB", '('|$80      ; C4C1 "TAB("
        .byte "T", 'O'|$80      ; C4C5 "TO"
        .byte "F", 'N'|$80      ; C4C7 "FN"
        .byte "SPC", '('|$80      ; C4C9 "SPC("
        .byte "THE", 'N'|$80      ; C4CD "THEN"
        .byte "A", 'T'|$80      ; C4D1 "AT"
        .byte "NO", 'T'|$80      ; C4D3 "NOT"
        .byte "STE", 'P'|$80      ; C4D6 "STEP"
        .byte '+'|$80      ; C4DA "+"
        .byte '-'|$80      ; C4DB "-"
        .byte '*'|$80      ; C4DC "*"
        .byte '/'|$80      ; C4DD "/"
        .byte '^'|$80      ; C4DE "^"
        .byte "AN", 'D'|$80      ; C4DF "AND"
        .byte "O", 'R'|$80      ; C4E2 "OR"
        .byte '>'|$80      ; C4E4 ">"
        .byte '='|$80      ; C4E5 "="
        .byte '<'|$80      ; C4E6 "<"
        .byte "SG", 'N'|$80      ; C4E7 "SGN"
        .byte "IN", 'T'|$80      ; C4EA "INT"
        .byte "AB", 'S'|$80      ; C4ED "ABS"
        .byte "US", 'R'|$80      ; C4F0 "USR"
        .byte "FR", 'E'|$80      ; C4F3 "FRE"
        .byte "SCRN", '('|$80      ; C4F6 "SCRN("
        .byte "PD", 'L'|$80      ; C4FB "PDL"
        .byte "PO", 'S'|$80      ; C4FE "POS"
        .byte "SQ", 'R'|$80      ; C501 "SQR"
        .byte "RN", 'D'|$80      ; C504 "RND"
        .byte "LO", 'G'|$80      ; C507 "LOG"
        .byte "EX", 'P'|$80      ; C50A "EXP"
        .byte "CO", 'S'|$80      ; C50D "COS"
        .byte "SI", 'N'|$80      ; C510 "SIN"
        .byte "TA", 'N'|$80      ; C513 "TAN"
        .byte "AT", 'N'|$80      ; C516 "ATN"
        .byte "PEE", 'K'|$80      ; C519 "PEEK"
        .byte "LE", 'N'|$80      ; C51D "LEN"
        .byte "STR", '$'|$80      ; C520 "STR$"
        .byte "VA", 'L'|$80      ; C524 "VAL"
        .byte "AS", 'C'|$80      ; C527 "ASC"
        .byte "CHR", '$'|$80      ; C52A "CHR$"
        .byte "LEFT", '$'|$80      ; C52E "LEFT$"
        .byte "RIGHT", '$'|$80      ; C533 "RIGHT$"
        .byte "MID", '$'|$80      ; C539 "MID$"
        .byte "L", 'M'|$80      ; C53D "LM"
        .byte "MOTO", 'R'|$80      ; C53F "MOTOR"
        .byte "TK200", '0'|$80      ; C544 "TK2000"
        .byte "M", 'P'|$80      ; C54A "MP"
        .byte "M", 'A'|$80      ; C54C "MA"
        .byte $00 ; C54E

; ----------------------------------------------------------------------------
; [DIF] Mensagens de erro em PORTUGUES (no MPF-II: ingles)
; ----------------------------------------------------------------------------
MENSERR:
        .byte "NEXT SEM FO", 'R'|$80      ; C54F "NEXT SEM FOR"
        .byte "SINTAXE", ' '|$80      ; C55B "SINTAXE "
        .byte "RETURN SEM GOSU", 'B'|$80      ; C563 "RETURN SEM GOSUB"
        .byte "NAO HA MAIS DAT", 'A'|$80      ; C573 "NAO HA MAIS DATA"
        .byte "VALOR ILEGA", 'L'|$80      ; C583 "VALOR ILEGAL"
        .byte "ESTOUR", 'O'|$80      ; C58F "ESTOURO"
        .byte "EXCEDE MEMORI", 'A'|$80      ; C596 "EXCEDE MEMORIA"
        .byte "COMANDO NAO DEFINID", 'O'|$80      ; C5A4 "COMANDO NAO DEFINIDO"
        .byte "INDICE ILEGA", 'L'|$80      ; C5B8 "INDICE ILEGAL"
        .byte "RE'DIM' DE ARRA", 'Y'|$80      ; C5C5 "RE'DIM' DE ARRAY"
        .byte "DIVISAO POR ZER", 'O'|$80      ; C5D5 "DIVISAO POR ZERO"
        .byte "COMANDO ILEGA", 'L'|$80      ; C5E5 "COMANDO ILEGAL"
        .byte "INCOMPATIVE", 'L'|$80      ; C5F3 "INCOMPATIVEL"
        .byte "EXCEDE STRIN", 'G'|$80      ; C5FF "EXCEDE STRING"
        .byte "FORMULA MUITO COMPLEX", 'A'|$80      ; C60C "FORMULA MUITO COMPLEXA"
        .byte "IMPOSSIVE", 'L'|$80      ; C622 "IMPOSSIVEL"
        .byte "FUNCAO NAO DEFINID", 'A'|$80      ; C62C "FUNCAO NAO DEFINIDA"
        .byte $20,$23,$45,$52,$52,$4F,$07 ; C63F
        .byte $00 ; C646
        .byte $20,$45,$4D,$20,$00 ; C647
        .byte $0D ; C64C
        .byte $42,$52,$45,$41,$4B,$07 ; C64D
        .byte $00                                     ; C653 |.|
LC654:
        tsx                        ; C654 BA      
        inx                        ; C655 E8      
        inx                        ; C656 E8      
        inx                        ; C657 E8      
        inx                        ; C658 E8      
LC659:
        lda $0101,x                ; C659 BD 01 01
        cmp #$81                   ; C65C C9 81   
        bne LC681                  ; C65E D0 21   
        lda $86                    ; C660 A5 86   
        bne LC66E                  ; C662 D0 0A   
        lda $0102,x                ; C664 BD 02 01
        sta $85                    ; C667 85 85   
        lda $0103,x                ; C669 BD 03 01
        sta $86                    ; C66C 85 86   
LC66E:
        cmp $0103,x                ; C66E DD 03 01
        bne LC67A                  ; C671 D0 07   
        lda $85                    ; C673 A5 85   
        cmp $0102,x                ; C675 DD 02 01
        beq LC681                  ; C678 F0 07   
LC67A:
        txa                        ; C67A 8A      
        clc                        ; C67B 18      
        adc #$12                   ; C67C 69 12   
        tax                        ; C67E AA      
        bne LC659                  ; C67F D0 D8    ; laco (volta)
LC681:
        rts                        ; C681 60      
BLTU:
        jsr REASON                 ; C682 20 D2 C6
        sta STREND                 ; C685 85 6D   
        sty $6E                    ; C687 84 6E   
LC689:
        sec                        ; C689 38      
        lda $96                    ; C68A A5 96   
        sbc $9B                    ; C68C E5 9B   
        sta $5E                    ; C68E 85 5E   
        tay                        ; C690 A8      
        lda $97                    ; C691 A5 97   
        sbc $9C                    ; C693 E5 9C   
        tax                        ; C695 AA      
        inx                        ; C696 E8      
        tya                        ; C697 98      
        beq LC6BD                  ; C698 F0 23   
        lda $96                    ; C69A A5 96   
        sec                        ; C69C 38      
        sbc $5E                    ; C69D E5 5E   
        sta $96                    ; C69F 85 96   
        bcs LC6A6                  ; C6A1 B0 03   
        dec $97                    ; C6A3 C6 97   
        sec                        ; C6A5 38      
LC6A6:
        lda $94                    ; C6A6 A5 94   
        sbc $5E                    ; C6A8 E5 5E   
        sta $94                    ; C6AA 85 94   
        bcs LC6B6                  ; C6AC B0 08   
        dec $95                    ; C6AE C6 95   
        bcc LC6B6                  ; C6B0 90 04   
LC6B2:
        lda ($96),y                ; C6B2 B1 96   
        sta ($94),y                ; C6B4 91 94   
LC6B6:
        dey                        ; C6B6 88      
        bne LC6B2                  ; C6B7 D0 F9    ; laco (volta)
        lda ($96),y                ; C6B9 B1 96   
        sta ($94),y                ; C6BB 91 94   
LC6BD:
        dec $97                    ; C6BD C6 97   
        dec $95                    ; C6BF C6 95   
        dex                        ; C6C1 CA      
        bne LC6B6                  ; C6C2 D0 F2    ; laco (volta)
        rts                        ; C6C4 60      
LC6C5:
        asl a                      ; C6C5 0A      
        adc #$36                   ; C6C6 69 36    ; "6"
        bcs LC6FF                  ; C6C8 B0 35   
        sta $5E                    ; C6CA 85 5E   
        tsx                        ; C6CC BA      
        cpx $5E                    ; C6CD E4 5E   
        bcc LC6FF                  ; C6CF 90 2E   
        rts                        ; C6D1 60      
REASON:
        cpy $70                    ; C6D2 C4 70   
        bcc LC6FE                  ; C6D4 90 28   
        bne LC6DC                  ; C6D6 D0 04   
        cmp FRETOP                 ; C6D8 C5 6F   
        bcc LC6FE                  ; C6DA 90 22   
LC6DC:
        pha                        ; C6DC 48      
        ldx #$09                   ; C6DD A2 09   
        tya                        ; C6DF 98      
LC6E0:
        pha                        ; C6E0 48      
        lda $93,x                  ; C6E1 B5 93   
        dex                        ; C6E3 CA      
        bpl LC6E0                  ; C6E4 10 FA    ; laco (volta)
        jsr GARBAG                 ; C6E6 20 9E D7
        ldx #$F7                   ; C6E9 A2 F7    ; "w" (c/ bit 7)
LC6EB:
        pla                        ; C6EB 68      
        sta $9D,x                  ; C6EC 95 9D   
        inx                        ; C6EE E8      
        bmi LC6EB                  ; C6EF 30 FA    ; laco (volta)
        pla                        ; C6F1 68      
        tay                        ; C6F2 A8      
        pla                        ; C6F3 68      
        cpy $70                    ; C6F4 C4 70   
        bcc LC6FE                  ; C6F6 90 06   
        bne LC6FF                  ; C6F8 D0 05   
        cmp FRETOP                 ; C6FA C5 6F   
        bcs LC6FF                  ; C6FC B0 01   
LC6FE:
        rts                        ; C6FE 60      
LC6FF:
        ldx #$47                   ; C6FF A2 47    ; [DIF] deslocamento da mensagem de erro padrao muda (mensagens em portugues tem tamanho diferente) | "G"
ERROR:
        bit $D8                    ; C701 24 D8   
        bpl LC708                  ; C703 10 03   
        jmp HANDLERR               ; C705 4C 4A E6
LC708:
        jsr CRDO                   ; C708 20 20 CE
        jsr LCE7F                  ; C70B 20 7F CE
LC70E:
        lda MENSERR,x              ; C70E BD 4F C5
        pha                        ; C711 48      
        jsr OUTDO                  ; C712 20 81 CE
        inx                        ; C715 E8      
        pla                        ; C716 68      
        bpl LC70E                  ; C717 10 F5    ; laco (volta)
        jsr STKINI                 ; C719 20 9A C9
        lda #$3F                   ; C71C A9 3F    ; "?"
        ldy #$C6                   ; C71E A0 C6    ; "F" (c/ bit 7)
LC720:
        jsr STROUT                 ; C720 20 5F CE
        ldy $76                    ; C723 A4 76   
        iny                        ; C725 C8      
        beq LC72B                  ; C726 F0 03   
        jsr INPRT                  ; C728 20 33 E0
LC72B:
        jsr CRDO                   ; C72B 20 20 CE
        ldx #$BE                   ; C72E A2 BE    ; ">" (c/ bit 7)
        jsr LC81D                  ; C730 20 1D C8
        stx $B8                    ; C733 86 B8   
        sty $B9                    ; C735 84 B9   
        lsr $D8                    ; C737 46 D8   
        jsr CHRGET                 ; C739 20 B1 00
        tax                        ; C73C AA      
        beq LC72B                  ; C73D F0 EC    ; laco (volta)
        ldx #$FF                   ; C73F A2 FF   
        stx $76                    ; C741 86 76   
        bcc LC74B                  ; C743 90 06   
        jsr LC86E                  ; C745 20 6E C8
        jmp LCB1F                  ; C748 4C 1F CB
LC74B:
        ldx PRGEND                 ; C74B A6 AF   
        stx VARTAB                 ; C74D 86 69   
        ldx $B0                    ; C74F A6 B0   
        stx $6A                    ; C751 86 6A   
        jsr LINGET                 ; C753 20 31 CD
        jsr LC86E                  ; C756 20 6E C8
        sty $0F                    ; C759 84 0F   
        jsr FNDLIN                 ; C75B 20 31 C9
        bcc LC7A4                  ; C75E 90 44   
        ldy #$01                   ; C760 A0 01   
        lda ($9B),y                ; C762 B1 9B   
        sta $5F                    ; C764 85 5F   
        lda VARTAB                 ; C766 A5 69   
        sta $5E                    ; C768 85 5E   
        lda $9C                    ; C76A A5 9C   
        sta $61                    ; C76C 85 61   
        lda $9B                    ; C76E A5 9B   
        dey                        ; C770 88      
        sbc ($9B),y                ; C771 F1 9B   
        clc                        ; C773 18      
        adc VARTAB                 ; C774 65 69   
        sta VARTAB                 ; C776 85 69   
        sta $60                    ; C778 85 60   
        lda $6A                    ; C77A A5 6A   
        adc #$FF                   ; C77C 69 FF   
        sta $6A                    ; C77E 85 6A   
        sbc $9C                    ; C780 E5 9C   
        tax                        ; C782 AA      
        sec                        ; C783 38      
        lda $9B                    ; C784 A5 9B   
        sbc VARTAB                 ; C786 E5 69   
        tay                        ; C788 A8      
        bcs LC78E                  ; C789 B0 03   
        inx                        ; C78B E8      
        dec $61                    ; C78C C6 61   
LC78E:
        clc                        ; C78E 18      
        adc $5E                    ; C78F 65 5E   
        bcc LC796                  ; C791 90 03   
        dec $5F                    ; C793 C6 5F   
        clc                        ; C795 18      
LC796:
        lda ($5E),y                ; C796 B1 5E   
        sta ($60),y                ; C798 91 60   
        iny                        ; C79A C8      
        bne LC796                  ; C79B D0 F9    ; laco (volta)
        inc $5F                    ; C79D E6 5F   
        inc $61                    ; C79F E6 61   
        dex                        ; C7A1 CA      
        bne LC796                  ; C7A2 D0 F2    ; laco (volta)
LC7A4:
        lda BUFIN                  ; C7A4 AD 00 02
        beq LC7E1                  ; C7A7 F0 38   
        lda MEMSIZ                 ; C7A9 A5 73   
        ldy $74                    ; C7AB A4 74   
        sta FRETOP                 ; C7AD 85 6F   
        sty $70                    ; C7AF 84 70   
        lda VARTAB                 ; C7B1 A5 69   
        sta $96                    ; C7B3 85 96   
        adc $0F                    ; C7B5 65 0F   
        sta $94                    ; C7B7 85 94   
        ldy $6A                    ; C7B9 A4 6A   
        sty $97                    ; C7BB 84 97   
        bcc LC7C0                  ; C7BD 90 01   
        iny                        ; C7BF C8      
LC7C0:
        sty $95                    ; C7C0 84 95   
        jsr BLTU                   ; C7C2 20 82 C6
        lda $50                    ; C7C5 A5 50   
        ldy $51                    ; C7C7 A4 51   
        sta $01FE                  ; C7C9 8D FE 01
        sty $01FF                  ; C7CC 8C FF 01
        lda STREND                 ; C7CF A5 6D   
        ldy $6E                    ; C7D1 A4 6E   
        sta VARTAB                 ; C7D3 85 69   
        sty $6A                    ; C7D5 84 6A   
        ldy $0F                    ; C7D7 A4 0F   
LC7D9:
        lda $01FB,y                ; C7D9 B9 FB 01
        dey                        ; C7DC 88      
        sta ($9B),y                ; C7DD 91 9B   
        bne LC7D9                  ; C7DF D0 F8    ; laco (volta)
LC7E1:
        jsr LC97C                  ; C7E1 20 7C C9
        lda TXTTAB                 ; C7E4 A5 67   
        ldy $68                    ; C7E6 A4 68   
        sta $5E                    ; C7E8 85 5E   
        sty $5F                    ; C7EA 84 5F   
        clc                        ; C7EC 18      
LC7ED:
        ldy #$01                   ; C7ED A0 01   
        lda ($5E),y                ; C7EF B1 5E   
        bne LC7FE                  ; C7F1 D0 0B   
        lda VARTAB                 ; C7F3 A5 69   
        sta PRGEND                 ; C7F5 85 AF   
        lda $6A                    ; C7F7 A5 6A   
        sta $B0                    ; C7F9 85 B0   
        jmp LC72B                  ; C7FB 4C 2B C7
LC7FE:
        ldy #$04                   ; C7FE A0 04   
LC800:
        iny                        ; C800 C8      
        lda ($5E),y                ; C801 B1 5E   
        bne LC800                  ; C803 D0 FB    ; laco (volta)
        iny                        ; C805 C8      
        tya                        ; C806 98      
        adc $5E                    ; C807 65 5E   
        tax                        ; C809 AA      
        ldy #$00                   ; C80A A0 00   
        sta ($5E),y                ; C80C 91 5E   
        lda $5F                    ; C80E A5 5F   
        adc #$00                   ; C810 69 00   
        iny                        ; C812 C8      
        sta ($5E),y                ; C813 91 5E   
        stx $5E                    ; C815 86 5E   
        sta $5F                    ; C817 85 5F   
        bcc LC7ED                  ; C819 90 D2    ; laco (volta)
INLIN:
        ldx #$80                   ; C81B A2 80   
LC81D:
        stx $33                    ; C81D 86 33   
        lda $0435                  ; C81F AD 35 04
        bne LC82A                  ; C822 D0 06   
LC824:
        jsr GETLN                  ; C824 20 6A FD
        jmp LC848                  ; C827 4C 48 C8
LC82A:
        lda $9FF0                  ; C82A AD F0 9F
        cmp #$01                   ; C82D C9 01   
        bne LC824                  ; C82F D0 F3    ; laco (volta)
        ldx #$00                   ; C831 A2 00   
        stx $0435                  ; C833 8E 35 04
        lda #$52                   ; C836 A9 52    ; "R"
        sta BUFIN,x                ; C838 9D 00 02
        inx                        ; C83B E8      
        lda #$55                   ; C83C A9 55    ; "U"
        sta BUFIN,x                ; C83E 9D 00 02
        inx                        ; C841 E8      
        lda #$4E                   ; C842 A9 4E    ; "N"
        sta BUFIN,x                ; C844 9D 00 02
        inx                        ; C847 E8      
LC848:
        cpx #$EF                   ; C848 E0 EF    ; "o" (c/ bit 7)
        bcc LC84E                  ; C84A 90 02   
        ldx #$EF                   ; C84C A2 EF    ; "o" (c/ bit 7)
LC84E:
        lda #$00                   ; C84E A9 00   
        sta BUFIN,x                ; C850 9D 00 02
        txa                        ; C853 8A      
        beq LC861                  ; C854 F0 0B   
LC856:
        lda $01FF,x                ; C856 BD FF 01
        and #$7F                   ; C859 29 7F   
        sta $01FF,x                ; C85B 9D FF 01
        dex                        ; C85E CA      
        bne LC856                  ; C85F D0 F5    ; laco (volta)
LC861:
        lda #$00                   ; C861 A9 00   
        ldx #$FF                   ; C863 A2 FF   
        ldy #$01                   ; C865 A0 01   
        rts                        ; C867 60      
INCHR:
        jsr CIN                    ; C868 20 0C FD
        and #$7F                   ; C86B 29 7F   
        rts                        ; C86D 60      
LC86E:
        ldx $B8                    ; C86E A6 B8   
        dex                        ; C870 CA      
        ldy #$04                   ; C871 A0 04   
        sty $13                    ; C873 84 13   
        bit $D6                    ; C875 24 D6   
        bpl LC881                  ; C877 10 08   
        pla                        ; C879 68      
        pla                        ; C87A 68      
        jsr LC97C                  ; C87B 20 7C C9
        jmp NEWSTT                 ; C87E 4C EC CA
LC881:
        inx                        ; C881 E8      
LC882:
        lda BUFIN,x                ; C882 BD 00 02
        bit $13                    ; C885 24 13   
        bvs LC88D                  ; C887 70 04   
        cmp #$20                   ; C889 C9 20    ; " "
        beq LC881                  ; C88B F0 F4    ; laco (volta)
LC88D:
        php                        ; C88D 08      
        sta $0E                    ; C88E 85 0E   
        plp                        ; C890 28      
        cmp #$22                   ; C891 C9 22    ; """
        beq LC909                  ; C893 F0 74   
        bvs LC8E4                  ; C895 70 4D   
        cmp #$3F                   ; C897 C9 3F    ; "?"
        bne LC89F                  ; C899 D0 04   
        lda #$BA                   ; C89B A9 BA    ; ":" (c/ bit 7)
        bne LC8E4                  ; C89D D0 45   
LC89F:
        cmp #$30                   ; C89F C9 30    ; "0"
        bcc LC8A7                  ; C8A1 90 04   
        cmp #$3C                   ; C8A3 C9 3C    ; "<"
        bcc LC8E4                  ; C8A5 90 3D   
LC8A7:
        sty $AD                    ; C8A7 84 AD   
        lda #$B0                   ; C8A9 A9 B0    ; "0" (c/ bit 7)
        sta $9D                    ; C8AB 85 9D   
        lda #$C2                   ; C8AD A9 C2    ; "B" (c/ bit 7)
        sta $9E                    ; C8AF 85 9E   
        ldy #$00                   ; C8B1 A0 00   
        sty $0F                    ; C8B3 84 0F   
        dey                        ; C8B5 88      
        stx $B8                    ; C8B6 86 B8   
        dex                        ; C8B8 CA      
LC8B9:
        iny                        ; C8B9 C8      
        bne LC8BE                  ; C8BA D0 02   
        inc $9E                    ; C8BC E6 9E   
LC8BE:
        inx                        ; C8BE E8      
LC8BF:
        lda BUFIN,x                ; C8BF BD 00 02
        cmp #$20                   ; C8C2 C9 20    ; " "
        beq LC8BE                  ; C8C4 F0 F8    ; laco (volta)
        sec                        ; C8C6 38      
        sbc ($9D),y                ; C8C7 F1 9D   
        beq LC8B9                  ; C8C9 F0 EE    ; laco (volta)
        cmp #$80                   ; C8CB C9 80   
        bne LC910                  ; C8CD D0 41   
        ora $0F                    ; C8CF 05 0F   
        cmp #$C5                   ; C8D1 C9 C5    ; "E" (c/ bit 7)
        bne LC8E2                  ; C8D3 D0 0D   
        lda $0201,x                ; C8D5 BD 01 02
        cmp #$4E                   ; C8D8 C9 4E    ; "N"
        beq LC910                  ; C8DA F0 34   
        cmp #$4F                   ; C8DC C9 4F    ; "O"
        beq LC910                  ; C8DE F0 30   
        lda #$C5                   ; C8E0 A9 C5    ; "E" (c/ bit 7)
LC8E2:
        ldy $AD                    ; C8E2 A4 AD   
LC8E4:
        inx                        ; C8E4 E8      
        iny                        ; C8E5 C8      
        sta $01FB,y                ; C8E6 99 FB 01
        lda $01FB,y                ; C8E9 B9 FB 01
        beq LC927                  ; C8EC F0 39   
        sec                        ; C8EE 38      
        sbc #$3A                   ; C8EF E9 3A    ; ":"
        beq LC8F7                  ; C8F1 F0 04   
        cmp #$49                   ; C8F3 C9 49    ; "I"
        bne LC8F9                  ; C8F5 D0 02   
LC8F7:
        sta $13                    ; C8F7 85 13   
LC8F9:
        sec                        ; C8F9 38      
        sbc #$78                   ; C8FA E9 78    ; "x"
        bne LC882                  ; C8FC D0 84    ; laco (volta)
        sta $0E                    ; C8FE 85 0E   
LC900:
        lda BUFIN,x                ; C900 BD 00 02
        beq LC8E4                  ; C903 F0 DF    ; laco (volta)
        cmp $0E                    ; C905 C5 0E   
        beq LC8E4                  ; C907 F0 DB    ; laco (volta)
LC909:
        iny                        ; C909 C8      
        sta $01FB,y                ; C90A 99 FB 01
        inx                        ; C90D E8      
        bne LC900                  ; C90E D0 F0    ; laco (volta)
LC910:
        ldx $B8                    ; C910 A6 B8   
        inc $0F                    ; C912 E6 0F   
LC914:
        lda ($9D),y                ; C914 B1 9D   
        iny                        ; C916 C8      
        bne LC91B                  ; C917 D0 02   
        inc $9E                    ; C919 E6 9E   
LC91B:
        asl a                      ; C91B 0A      
        bcc LC914                  ; C91C 90 F6    ; laco (volta)
        lda ($9D),y                ; C91E B1 9D   
        bne LC8BF                  ; C920 D0 9D    ; laco (volta)
        lda BUFIN,x                ; C922 BD 00 02
        bpl LC8E2                  ; C925 10 BB    ; laco (volta)
LC927:
        sta $01FD,y                ; C927 99 FD 01
        dec $B9                    ; C92A C6 B9   
        lda #$FF                   ; C92C A9 FF   
        sta $B8                    ; C92E 85 B8   
        rts                        ; C930 60      
FNDLIN:
        lda TXTTAB                 ; C931 A5 67   
        ldx $68                    ; C933 A6 68   
LC935:
        ldy #$01                   ; C935 A0 01   
        sta $9B                    ; C937 85 9B   
        stx $9C                    ; C939 86 9C   
        lda ($9B),y                ; C93B B1 9B   
        beq LC95E                  ; C93D F0 1F   
        iny                        ; C93F C8      
        iny                        ; C940 C8      
        lda $51                    ; C941 A5 51   
        cmp ($9B),y                ; C943 D1 9B   
        bcc LC95F                  ; C945 90 18   
        beq LC94C                  ; C947 F0 03   
        dey                        ; C949 88      
        bne LC955                  ; C94A D0 09   
LC94C:
        lda $50                    ; C94C A5 50   
        dey                        ; C94E 88      
        cmp ($9B),y                ; C94F D1 9B   
        bcc LC95F                  ; C951 90 0C   
        beq LC95F                  ; C953 F0 0A   
LC955:
        dey                        ; C955 88      
        lda ($9B),y                ; C956 B1 9B   
        tax                        ; C958 AA      
        dey                        ; C959 88      
        lda ($9B),y                ; C95A B1 9B   
        bcs LC935                  ; C95C B0 D7    ; laco (volta)
LC95E:
        clc                        ; C95E 18      
LC95F:
        rts                        ; C95F 60      
        bne LC95F                  ; C960 D0 FD    ; laco (volta)
SCRTCH:
        lda #$00                   ; C962 A9 00   
        sta $D6                    ; C964 85 D6   
        tay                        ; C966 A8      
        sta (TXTTAB),y             ; C967 91 67   
        iny                        ; C969 C8      
        sta (TXTTAB),y             ; C96A 91 67   
        lda TXTTAB                 ; C96C A5 67   
        adc #$02                   ; C96E 69 02   
        sta VARTAB                 ; C970 85 69   
        sta PRGEND                 ; C972 85 AF   
        lda $68                    ; C974 A5 68   
        adc #$00                   ; C976 69 00   
        sta $6A                    ; C978 85 6A   
        sta $B0                    ; C97A 85 B0   
LC97C:
        jsr STXPT                  ; C97C 20 AE C9
        lda #$00                   ; C97F A9 00   
        bne LC9AD                  ; C981 D0 2A   
CLEARC:
        lda MEMSIZ                 ; C983 A5 73   
        ldy $74                    ; C985 A4 74   
        sta FRETOP                 ; C987 85 6F   
        sty $70                    ; C989 84 70   
        lda VARTAB                 ; C98B A5 69   
        ldy $6A                    ; C98D A4 6A   
        sta ARYTAB                 ; C98F 85 6B   
        sty $6C                    ; C991 84 6C   
        sta STREND                 ; C993 85 6D   
        sty $6E                    ; C995 84 6E   
        jsr RESTORE                ; C997 20 69 CB
STKINI:
        ldx #$55                   ; C99A A2 55    ; "U"
        stx $52                    ; C99C 86 52   
        pla                        ; C99E 68      
        tay                        ; C99F A8      
        pla                        ; C9A0 68      
        ldx #$F8                   ; C9A1 A2 F8    ; "x" (c/ bit 7)
        txs                        ; C9A3 9A      
        pha                        ; C9A4 48      
        tya                        ; C9A5 98      
        pha                        ; C9A6 48      
        lda #$00                   ; C9A7 A9 00   
        sta $7A                    ; C9A9 85 7A   
        sta $14                    ; C9AB 85 14   
LC9AD:
        rts                        ; C9AD 60      
STXPT:
        clc                        ; C9AE 18      
        lda TXTTAB                 ; C9AF A5 67   
        adc #$FF                   ; C9B1 69 FF   
        sta $B8                    ; C9B3 85 B8   
        lda $68                    ; C9B5 A5 68   
        adc #$FF                   ; C9B7 69 FF   
        sta $B9                    ; C9B9 85 B9   
        rts                        ; C9BB 60      
        bcc LC9C8                  ; C9BC 90 0A   
        beq LC9C8                  ; C9BE F0 08   
        cmp #$C9                   ; C9C0 C9 C9    ; "I" (c/ bit 7)
        beq LC9C8                  ; C9C2 F0 04   
        cmp #$2C                   ; C9C4 C9 2C    ; ","
        bne LC9AD                  ; C9C6 D0 E5    ; laco (volta)
LC9C8:
        jsr LINGET                 ; C9C8 20 31 CD
        jsr FNDLIN                 ; C9CB 20 31 C9
        jsr CHRGOT                 ; C9CE 20 B7 00
        beq LC9E3                  ; C9D1 F0 10   
        cmp #$C9                   ; C9D3 C9 C9    ; "I" (c/ bit 7)
        beq LC9DB                  ; C9D5 F0 04   
        cmp #$2C                   ; C9D7 C9 2C    ; ","
        bne LC95F                  ; C9D9 D0 84    ; laco (volta)
LC9DB:
        jsr CHRGET                 ; C9DB 20 B1 00
        jsr LINGET                 ; C9DE 20 31 CD
        bne LC9AD                  ; C9E1 D0 CA    ; laco (volta)
LC9E3:
        pla                        ; C9E3 68      
        pla                        ; C9E4 68      
        lda $50                    ; C9E5 A5 50   
        ora $51                    ; C9E7 05 51   
        bne LC9F1                  ; C9E9 D0 06   
        lda #$FF                   ; C9EB A9 FF   
        sta $50                    ; C9ED 85 50   
        sta $51                    ; C9EF 85 51   
LC9F1:
        ldy #$01                   ; C9F1 A0 01   
        lda ($9B),y                ; C9F3 B1 9B   
        beq LCA3B                  ; C9F5 F0 44   
        jsr ISCNTC                 ; C9F7 20 78 CB
        jsr CRDO                   ; C9FA 20 20 CE
        iny                        ; C9FD C8      
        lda ($9B),y                ; C9FE B1 9B   
        tax                        ; CA00 AA      
        iny                        ; CA01 C8      
        lda ($9B),y                ; CA02 B1 9B   
        cmp $51                    ; CA04 C5 51   
        bne LCA0C                  ; CA06 D0 04   
        cpx $50                    ; CA08 E4 50   
        beq LCA0E                  ; CA0A F0 02   
LCA0C:
        bcs LCA3B                  ; CA0C B0 2D   
LCA0E:
        sty $85                    ; CA0E 84 85   
        jsr LINPRT                 ; CA10 20 3E E0
        lda #$20                   ; CA13 A9 20    ; " "
LCA15:
        ldy $85                    ; CA15 A4 85   
        and #$7F                   ; CA17 29 7F   
LCA19:
        jsr OUTDO                  ; CA19 20 81 CE
LCA1C:
        lda $24                    ; CA1C A5 24   
        cmp #$26                   ; CA1E C9 26    ; "&"
        bcc LCA29                  ; CA20 90 07   
        jsr CRDO                   ; CA22 20 20 CE
        lda #$05                   ; CA25 A9 05   
        sta $24                    ; CA27 85 24   
LCA29:
        iny                        ; CA29 C8      
        lda ($9B),y                ; CA2A B1 9B   
        bne LCA4B                  ; CA2C D0 1D   
        tay                        ; CA2E A8      
        lda ($9B),y                ; CA2F B1 9B   
        tax                        ; CA31 AA      
        iny                        ; CA32 C8      
        lda ($9B),y                ; CA33 B1 9B   
        stx $9B                    ; CA35 86 9B   
        sta $9C                    ; CA37 85 9C   
        bne LC9F1                  ; CA39 D0 B6    ; laco (volta)
LCA3B:
        lda #$0D                   ; CA3B A9 0D   
        jsr OUTDO                  ; CA3D 20 81 CE
        jmp NEWSTT                 ; CA40 4C EC CA
LCA43:
        iny                        ; CA43 C8      
        bne LCA48                  ; CA44 D0 02   
        inc $9E                    ; CA46 E6 9E   
LCA48:
        lda ($9D),y                ; CA48 B1 9D   
        rts                        ; CA4A 60      
LCA4B:
        bpl LCA19                  ; CA4B 10 CC    ; laco (volta)
        jmp LF738                  ; CA4D 4C 38 F7
LCA50:
        sec                        ; CA50 38      
        sbc #$7F                   ; CA51 E9 7F   
        tax                        ; CA53 AA      
        sty $85                    ; CA54 84 85   
        ldy #$B0                   ; CA56 A0 B0    ; "0" (c/ bit 7)
        sty $9D                    ; CA58 84 9D   
        ldy #$C2                   ; CA5A A0 C2    ; "B" (c/ bit 7)
        sty $9E                    ; CA5C 84 9E   
        ldy #$FF                   ; CA5E A0 FF   
LCA60:
        dex                        ; CA60 CA      
        beq LCA6A                  ; CA61 F0 07   
LCA63:
        jsr LCA43                  ; CA63 20 43 CA
        bpl LCA63                  ; CA66 10 FB    ; laco (volta)
        bmi LCA60                  ; CA68 30 F6    ; laco (volta)
LCA6A:
        lda #$20                   ; CA6A A9 20    ; " "
        jsr OUTDO                  ; CA6C 20 81 CE
LCA6F:
        jsr LCA43                  ; CA6F 20 43 CA
        bmi LCA79                  ; CA72 30 05   
        jsr OUTDO                  ; CA74 20 81 CE
        bne LCA6F                  ; CA77 D0 F6    ; laco (volta)
LCA79:
        jsr OUTDO                  ; CA79 20 81 CE
        lda #$20                   ; CA7C A9 20    ; " "
        bne LCA15                  ; CA7E D0 95    ; laco (volta)
        lda #$80                   ; CA80 A9 80   
        sta $14                    ; CA82 85 14   
        jsr LET                    ; CA84 20 6B CD
        jsr LC654                  ; CA87 20 54 C6
        bne LCA91                  ; CA8A D0 05   
        txa                        ; CA8C 8A      
        adc #$0F                   ; CA8D 69 0F   
        tax                        ; CA8F AA      
        txs                        ; CA90 9A      
LCA91:
        pla                        ; CA91 68      
        pla                        ; CA92 68      
        lda #$09                   ; CA93 A9 09   
        jsr LC6C5                  ; CA95 20 C5 C6
        jsr DATAN                  ; CA98 20 C8 CC
        clc                        ; CA9B 18      
        tya                        ; CA9C 98      
        adc $B8                    ; CA9D 65 B8   
        pha                        ; CA9F 48      
        lda $B9                    ; CAA0 A5 B9   
        adc #$00                   ; CAA2 69 00   
        pha                        ; CAA4 48      
        lda $76                    ; CAA5 A5 76   
        pha                        ; CAA7 48      
        lda CURLIN                 ; CAA8 A5 75   
        pha                        ; CAAA 48      
        lda #$C1                   ; CAAB A9 C1    ; "A" (c/ bit 7)
        jsr LD1E8                  ; CAAD 20 E8 D1
        jsr CHKNUM                 ; CAB0 20 92 D0
        jsr FRMNUM                 ; CAB3 20 8F D0
        lda $A2                    ; CAB6 A5 A2   
        ora #$7F                   ; CAB8 09 7F   
        and $9E                    ; CABA 25 9E   
        sta $9E                    ; CABC 85 9E   
        lda #$C9                   ; CABE A9 C9    ; "I" (c/ bit 7)
        ldy #$CA                   ; CAC0 A0 CA    ; "J" (c/ bit 7)
        sta $5E                    ; CAC2 85 5E   
        sty $5F                    ; CAC4 84 5F   
        jmp LD148                  ; CAC6 4C 48 D1
        .byte $A9,$2D,$A0,$DC,$20,$13,$DE,$20         ; CAC9 |)- \ .^ |
        .byte $B7,$00,$C9,$C7,$D0,$06,$20,$B1         ; CAD1 |7.IGP. 1|
        .byte $00,$20,$8F,$D0,$20,$9C,$DE,$20         ; CAD9 |. .P .^ |
        .byte $3D,$D1,$A5,$86,$48,$A5,$85,$48         ; CAE1 |=Q%.H%.H|
        .byte $A9,$81,$48                             ; CAE9 |).H|
NEWSTT:
        tsx                        ; CAEC BA      
        stx $F8                    ; CAED 86 F8   
        jsr ISCNTC                 ; CAEF 20 78 CB
        lda $B8                    ; CAF2 A5 B8   
        ldy $B9                    ; CAF4 A4 B9   
        ldx $76                    ; CAF6 A6 76   
        inx                        ; CAF8 E8      
        beq LCAFF                  ; CAF9 F0 04   
        sta OLDTXT                 ; CAFB 85 79   
        sty $7A                    ; CAFD 84 7A   
LCAFF:
        ldy #$00                   ; CAFF A0 00   
        lda ($B8),y                ; CB01 B1 B8   
        bne LCB62                  ; CB03 D0 5D   
        ldy #$02                   ; CB05 A0 02   
        lda ($B8),y                ; CB07 B1 B8   
        clc                        ; CB09 18      
        beq LCB40                  ; CB0A F0 34   
        iny                        ; CB0C C8      
        lda ($B8),y                ; CB0D B1 B8   
        sta CURLIN                 ; CB0F 85 75   
        iny                        ; CB11 C8      
        lda ($B8),y                ; CB12 B1 B8   
        sta $76                    ; CB14 85 76   
        tya                        ; CB16 98      
        adc $B8                    ; CB17 65 B8   
        sta $B8                    ; CB19 85 B8   
        bcc LCB1F                  ; CB1B 90 02   
        inc $B9                    ; CB1D E6 B9   
LCB1F:
        bit $F2                    ; CB1F 24 F2   
        bpl LCB37                  ; CB21 10 14   
        ldx $76                    ; CB23 A6 76   
        inx                        ; CB25 E8      
        beq LCB37                  ; CB26 F0 0F   
        lda #$23                   ; CB28 A9 23    ; "#"
        jsr OUTDO                  ; CB2A 20 81 CE
        ldx CURLIN                 ; CB2D A6 75   
        lda $76                    ; CB2F A5 76   
        jsr LINPRT                 ; CB31 20 3E E0
        jsr LCE7C                  ; CB34 20 7C CE
LCB37:
        jsr CHRGET                 ; CB37 20 B1 00
        jsr LCB42                  ; CB3A 20 42 CB
        jmp NEWSTT                 ; CB3D 4C EC CA
LCB40:
        beq LCBAF                  ; CB40 F0 6D   
LCB42:
        beq LCB77                  ; CB42 F0 33   
LCB44:
        sbc #$80                   ; CB44 E9 80   
        bcc LCB5F                  ; CB46 90 17   
        cmp #$40                   ; CB48 C9 40    ; "@"
        bcc LCB52                  ; CB4A 90 06   
        cmp #$6B                   ; CB4C C9 6B    ; "k"
        bcc LCB66                  ; CB4E 90 16   
        sbc #$12                   ; CB50 E9 12   
LCB52:
        asl a                      ; CB52 0A      
        tay                        ; CB53 A8      
        lda $C2D7,y                ; CB54 B9 D7 C2
        pha                        ; CB57 48      
        lda CMDTABL,y              ; CB58 B9 D6 C2
        pha                        ; CB5B 48      
        jmp CHRGET                 ; CB5C 4C B1 00
LCB5F:
        jmp LET                    ; CB5F 4C 6B CD
LCB62:
        cmp #$3A                   ; CB62 C9 3A    ; ":"
        beq LCB1F                  ; CB64 F0 B9    ; laco (volta)
LCB66:
        jmp LD1F1                  ; CB66 4C F1 D1
RESTORE:
        sec                        ; CB69 38      
        lda TXTTAB                 ; CB6A A5 67   
        sbc #$01                   ; CB6C E9 01   
        ldy $68                    ; CB6E A4 68   
        bcs LCB73                  ; CB70 B0 01   
        dey                        ; CB72 88      
LCB73:
        sta DATPTR                 ; CB73 85 7D   
        sty $7E                    ; CB75 84 7E   
LCB77:
        rts                        ; CB77 60      
ISCNTC:
        sty $EF                    ; CB78 84 EF   
        jsr SCAN1                  ; CB7A 20 43 F0
        ldy $EF                    ; CB7D A4 EF   
        nop                        ; CB7F EA      
        cmp #$83                   ; CB80 C9 83   
        beq LCB85                  ; CB82 F0 01   
        rts                        ; CB84 60      
LCB85:
        jsr INCHR                  ; CB85 20 68 C8
LCB88:
        ldx #$FF                   ; CB88 A2 FF   
        bit $D8                    ; CB8A 24 D8   
        bpl LCB91                  ; CB8C 10 03   
        jmp HANDLERR               ; CB8E 4C 4A E6
LCB91:
        cmp #$03                   ; CB91 C9 03   
        bcs LCB96                  ; CB93 B0 01   
        clc                        ; CB95 18      
LCB96:
        bne LCBD4                  ; CB96 D0 3C   
        lda $B8                    ; CB98 A5 B8   
        ldy $B9                    ; CB9A A4 B9   
        ldx $76                    ; CB9C A6 76   
        inx                        ; CB9E E8      
        beq LCBAD                  ; CB9F F0 0C   
        sta OLDTXT                 ; CBA1 85 79   
        sty $7A                    ; CBA3 84 7A   
        lda CURLIN                 ; CBA5 A5 75   
        ldy $76                    ; CBA7 A4 76   
        sta OLDLIN                 ; CBA9 85 77   
        sty $78                    ; CBAB 84 78   
LCBAD:
        pla                        ; CBAD 68      
        pla                        ; CBAE 68      
LCBAF:
        lda #$4C                   ; CBAF A9 4C    ; "L"
        ldy #$C6                   ; CBB1 A0 C6    ; "F" (c/ bit 7)
        bcc LCBB8                  ; CBB3 90 03   
        jmp LC720                  ; CBB5 4C 20 C7
LCBB8:
        jmp LC72B                  ; CBB8 4C 2B C7
CONT:
        bne LCBD4                  ; CBBB D0 17   
        ldx #$D3                   ; CBBD A2 D3    ; "S" (c/ bit 7)
        ldy $7A                    ; CBBF A4 7A   
        bne LCBC6                  ; CBC1 D0 03   
        jmp ERROR                  ; CBC3 4C 01 C7
LCBC6:
        lda OLDTXT                 ; CBC6 A5 79   
        sta $B8                    ; CBC8 85 B8   
        sty $B9                    ; CBCA 84 B9   
        lda OLDLIN                 ; CBCC A5 77   
        ldy $78                    ; CBCE A4 78   
        sta CURLIN                 ; CBD0 85 75   
        sty $76                    ; CBD2 84 76   
LCBD4:
        rts                        ; CBD4 60      
SAVE:
        sec                        ; CBD5 38      
        lda PRGEND                 ; CBD6 A5 AF   
        sbc TXTTAB                 ; CBD8 E5 67   
        sta $50                    ; CBDA 85 50   
        lda $B0                    ; CBDC A5 B0   
        sbc $68                    ; CBDE E5 68   
        sta $51                    ; CBE0 85 51   
        jsr LCC15                  ; CBE2 20 15 CC
        jsr LFECD                  ; CBE5 20 CD FE
        jsr LCC26                  ; CBE8 20 26 CC
        jmp LFECD                  ; CBEB 4C CD FE
LOAD:
        jsr LCC15                  ; CBEE 20 15 CC
        jsr LFEFD                  ; CBF1 20 FD FE
        clc                        ; CBF4 18      
        lda TXTTAB                 ; CBF5 A5 67   
        adc $50                    ; CBF7 65 50   
        sta VARTAB                 ; CBF9 85 69   
        lda $68                    ; CBFB A5 68   
        adc $51                    ; CBFD 65 51   
        sta $6A                    ; CBFF 85 6A   
        lda $52                    ; CC01 A5 52   
        sta $D6                    ; CC03 85 D6   
        jsr LCC26                  ; CC05 20 26 CC
        jsr LFEFD                  ; CC08 20 FD FE
        bit $D6                    ; CC0B 24 D6   
        bpl LCC12                  ; CC0D 10 03   
        jmp LC97C                  ; CC0F 4C 7C C9
LCC12:
        jmp LC7E1                  ; CC12 4C E1 C7
LCC15:
        lda #$50                   ; CC15 A9 50    ; "P"
        ldy #$00                   ; CC17 A0 00   
        sta $3C                    ; CC19 85 3C   
        sty $3D                    ; CC1B 84 3D   
        lda #$52                   ; CC1D A9 52    ; "R"
        sta $3E                    ; CC1F 85 3E   
        sty $3F                    ; CC21 84 3F   
        sty $D6                    ; CC23 84 D6   
        rts                        ; CC25 60      
LCC26:
        lda TXTTAB                 ; CC26 A5 67   
        ldy $68                    ; CC28 A4 68   
        sta $3C                    ; CC2A 85 3C   
        sty $3D                    ; CC2C 84 3D   
        lda VARTAB                 ; CC2E A5 69   
        ldy $6A                    ; CC30 A4 6A   
        sta $3E                    ; CC32 85 3E   
        sty $3F                    ; CC34 84 3F   
        rts                        ; CC36 60      
RUN:
        php                        ; CC37 08      
        dec $76                    ; CC38 C6 76   
        plp                        ; CC3A 28      
        bne LCC40                  ; CC3B D0 03   
        jmp LC97C                  ; CC3D 4C 7C C9
LCC40:
        jsr CLEARC                 ; CC40 20 83 C9
        jmp LCC5A                  ; CC43 4C 5A CC
        lda #$03                   ; CC46 A9 03   
        jsr LC6C5                  ; CC48 20 C5 C6
        lda $B9                    ; CC4B A5 B9   
        pha                        ; CC4D 48      
        lda $B8                    ; CC4E A5 B8   
        pha                        ; CC50 48      
        lda $76                    ; CC51 A5 76   
        pha                        ; CC53 48      
        lda CURLIN                 ; CC54 A5 75   
        pha                        ; CC56 48      
        lda #$B0                   ; CC57 A9 B0    ; "0" (c/ bit 7)
        pha                        ; CC59 48      
LCC5A:
        jsr CHRGOT                 ; CC5A 20 B7 00
        jsr GOTO                   ; CC5D 20 63 CC
        jmp NEWSTT                 ; CC60 4C EC CA
GOTO:
        jsr LINGET                 ; CC63 20 31 CD
        jsr REMN                   ; CC66 20 CB CC
        lda $76                    ; CC69 A5 76   
        cmp $51                    ; CC6B C5 51   
        bcs LCC7A                  ; CC6D B0 0B   
        tya                        ; CC6F 98      
        sec                        ; CC70 38      
        adc $B8                    ; CC71 65 B8   
        ldx $B9                    ; CC73 A6 B9   
        bcc LCC7E                  ; CC75 90 07   
        inx                        ; CC77 E8      
        bcs LCC7E                  ; CC78 B0 04   
LCC7A:
        lda TXTTAB                 ; CC7A A5 67   
        ldx $68                    ; CC7C A6 68   
LCC7E:
        jsr LC935                  ; CC7E 20 35 C9
        bcc LCCA1                  ; CC81 90 1E   
        lda $9B                    ; CC83 A5 9B   
        sbc #$01                   ; CC85 E9 01   
        sta $B8                    ; CC87 85 B8   
        lda $9C                    ; CC89 A5 9C   
        sbc #$00                   ; CC8B E9 00   
        sta $B9                    ; CC8D 85 B9   
LCC8F:
        rts                        ; CC8F 60      
        bne LCC8F                  ; CC90 D0 FD    ; laco (volta)
        lda #$FF                   ; CC92 A9 FF   
        sta $85                    ; CC94 85 85   
        jsr LC654                  ; CC96 20 54 C6
        txs                        ; CC99 9A      
        cmp #$B0                   ; CC9A C9 B0    ; "0" (c/ bit 7)
        beq LCCA9                  ; CC9C F0 0B   
        ldx #$14                   ; CC9E A2 14   
        .byte $2C                                     ; CCA0 |,|
LCCA1:
        ldx #$55                   ; CCA1 A2 55    ; "U"
        jmp ERROR                  ; CCA3 4C 01 C7
LCCA6:
        jmp LD1F1                  ; CCA6 4C F1 D1
LCCA9:
        pla                        ; CCA9 68      
        pla                        ; CCAA 68      
        cpy #$42                   ; CCAB C0 42    ; "B"
        beq LCCEA                  ; CCAD F0 3B   
        sta CURLIN                 ; CCAF 85 75   
        pla                        ; CCB1 68      
        sta $76                    ; CCB2 85 76   
        pla                        ; CCB4 68      
        sta $B8                    ; CCB5 85 B8   
        pla                        ; CCB7 68      
        sta $B9                    ; CCB8 85 B9   
DATA:
        jsr DATAN                  ; CCBA 20 C8 CC
ADDON:
        tya                        ; CCBD 98      
        clc                        ; CCBE 18      
        adc $B8                    ; CCBF 65 B8   
        sta $B8                    ; CCC1 85 B8   
        bcc LCCC7                  ; CCC3 90 02   
        inc $B9                    ; CCC5 E6 B9   
LCCC7:
        rts                        ; CCC7 60      
DATAN:
        ldx #$3A                   ; CCC8 A2 3A    ; ":"
        .byte $2C                                     ; CCCA |,|
REMN:
        ldx #$00                   ; CCCB A2 00   
        stx $0D                    ; CCCD 86 0D   
        ldy #$00                   ; CCCF A0 00   
        sty $0E                    ; CCD1 84 0E   
LCCD3:
        lda $0E                    ; CCD3 A5 0E   
        ldx $0D                    ; CCD5 A6 0D   
        sta $0D                    ; CCD7 85 0D   
        stx $0E                    ; CCD9 86 0E   
LCCDB:
        lda ($B8),y                ; CCDB B1 B8   
        beq LCCC7                  ; CCDD F0 E8    ; laco (volta)
        cmp $0E                    ; CCDF C5 0E   
        beq LCCC7                  ; CCE1 F0 E4    ; laco (volta)
        iny                        ; CCE3 C8      
        cmp #$22                   ; CCE4 C9 22    ; """
        bne LCCDB                  ; CCE6 D0 F3    ; laco (volta)
        beq LCCD3                  ; CCE8 F0 E9    ; laco (volta)
LCCEA:
        pla                        ; CCEA 68      
        pla                        ; CCEB 68      
        pla                        ; CCEC 68      
        rts                        ; CCED 60      
        jsr FRMEVL                 ; CCEE 20 A3 D0
        jsr CHRGOT                 ; CCF1 20 B7 00
        cmp #$AB                   ; CCF4 C9 AB    ; "+" (c/ bit 7)
        beq LCCFD                  ; CCF6 F0 05   
        lda #$C4                   ; CCF8 A9 C4    ; "D" (c/ bit 7)
        jsr LD1E8                  ; CCFA 20 E8 D1
LCCFD:
        lda $9D                    ; CCFD A5 9D   
        bne LCD06                  ; CCFF D0 05   
        jsr REMN                   ; CD01 20 CB CC
        beq ADDON                  ; CD04 F0 B7    ; laco (volta)
LCD06:
        jsr CHRGOT                 ; CD06 20 B7 00
        bcs LCD0E                  ; CD09 B0 03   
        jmp GOTO                   ; CD0B 4C 63 CC
LCD0E:
        jmp LCB42                  ; CD0E 4C 42 CB
        jsr GTBYT                  ; CD11 20 12 DA
        pha                        ; CD14 48      
        cmp #$B0                   ; CD15 C9 B0    ; "0" (c/ bit 7)
        beq LCD1D                  ; CD17 F0 04   
LCD19:
        cmp #$AB                   ; CD19 C9 AB    ; "+" (c/ bit 7)
        bne LCCA6                  ; CD1B D0 89    ; laco (volta)
LCD1D:
        dec $A1                    ; CD1D C6 A1   
        bne LCD25                  ; CD1F D0 04   
        pla                        ; CD21 68      
        jmp LCB44                  ; CD22 4C 44 CB
LCD25:
        jsr CHRGET                 ; CD25 20 B1 00
        jsr LINGET                 ; CD28 20 31 CD
        cmp #$2C                   ; CD2B C9 2C    ; ","
        beq LCD1D                  ; CD2D F0 EE    ; laco (volta)
        pla                        ; CD2F 68      
LCD30:
        rts                        ; CD30 60      
LINGET:
        ldx #$00                   ; CD31 A2 00   
        stx $50                    ; CD33 86 50   
        stx $51                    ; CD35 86 51   
LCD37:
        bcs LCD30                  ; CD37 B0 F7    ; laco (volta)
        sbc #$2F                   ; CD39 E9 2F    ; "/"
        sta $0D                    ; CD3B 85 0D   
        lda $51                    ; CD3D A5 51   
        sta $5E                    ; CD3F 85 5E   
        cmp #$19                   ; CD41 C9 19   
        bcs LCD19                  ; CD43 B0 D4    ; laco (volta)
        lda $50                    ; CD45 A5 50   
        asl a                      ; CD47 0A      
        rol $5E                    ; CD48 26 5E   
        asl a                      ; CD4A 0A      
        rol $5E                    ; CD4B 26 5E   
        adc $50                    ; CD4D 65 50   
        sta $50                    ; CD4F 85 50   
        lda $5E                    ; CD51 A5 5E   
        adc $51                    ; CD53 65 51   
        sta $51                    ; CD55 85 51   
        asl $50                    ; CD57 06 50   
        rol $51                    ; CD59 26 51   
        lda $50                    ; CD5B A5 50   
        adc $0D                    ; CD5D 65 0D   
        sta $50                    ; CD5F 85 50   
        bcc LCD65                  ; CD61 90 02   
        inc $51                    ; CD63 E6 51   
LCD65:
        jsr CHRGET                 ; CD65 20 B1 00
        jmp LCD37                  ; CD68 4C 37 CD
LET:
        jsr PTRGET                 ; CD6B 20 03 D3
        sta $85                    ; CD6E 85 85   
        sty $86                    ; CD70 84 86   
        lda #$D0                   ; CD72 A9 D0    ; "P" (c/ bit 7)
        jsr LD1E8                  ; CD74 20 E8 D1
        lda $12                    ; CD77 A5 12   
        pha                        ; CD79 48      
        lda $11                    ; CD7A A5 11   
        pha                        ; CD7C 48      
        jsr FRMEVL                 ; CD7D 20 A3 D0
        pla                        ; CD80 68      
        rol a                      ; CD81 2A      
        jsr CHKVAL                 ; CD82 20 95 D0
        bne LCD9F                  ; CD85 D0 18   
        pla                        ; CD87 68      
LCD88:
        bpl LCD9C                  ; CD88 10 12   
        jsr LDE8C                  ; CD8A 20 8C DE
        jsr AYINT                  ; CD8D 20 26 D4
        ldy #$00                   ; CD90 A0 00   
        lda $A0                    ; CD92 A5 A0   
        sta ($85),y                ; CD94 91 85   
        iny                        ; CD96 C8      
        lda $A1                    ; CD97 A5 A1   
        sta ($85),y                ; CD99 91 85   
        rts                        ; CD9B 60      
LCD9C:
        jmp LDE41                  ; CD9C 4C 41 DE
LCD9F:
        pla                        ; CD9F 68      
LCDA0:
        ldy #$02                   ; CDA0 A0 02   
        lda ($A0),y                ; CDA2 B1 A0   
        cmp $70                    ; CDA4 C5 70   
        bcc LCDBF                  ; CDA6 90 17   
        bne LCDB1                  ; CDA8 D0 07   
        dey                        ; CDAA 88      
        lda ($A0),y                ; CDAB B1 A0   
        cmp FRETOP                 ; CDAD C5 6F   
        bcc LCDBF                  ; CDAF 90 0E   
LCDB1:
        ldy $A1                    ; CDB1 A4 A1   
        cpy $6A                    ; CDB3 C4 6A   
        bcc LCDBF                  ; CDB5 90 08   
        bne LCDC6                  ; CDB7 D0 0D   
        lda $A0                    ; CDB9 A5 A0   
        cmp VARTAB                 ; CDBB C5 69   
        bcs LCDC6                  ; CDBD B0 07   
LCDBF:
        lda $A0                    ; CDBF A5 A0   
        ldy $A1                    ; CDC1 A4 A1   
        jmp COPY                   ; CDC3 4C DC CD
LCDC6:
        ldy #$00                   ; CDC6 A0 00   
        lda ($A0),y                ; CDC8 B1 A0   
        jsr STRINI                 ; CDCA 20 EF D6
        lda $8C                    ; CDCD A5 8C   
        ldy $8D                    ; CDCF A4 8D   
        sta $AB                    ; CDD1 85 AB   
        sty $AC                    ; CDD3 84 AC   
        jsr MOVINS                 ; CDD5 20 EE D8
        lda #$9D                   ; CDD8 A9 9D   
        ldy #$00                   ; CDDA A0 00   
COPY:
        sta $8C                    ; CDDC 85 8C   
        sty $8D                    ; CDDE 84 8D   
        jsr FRETMS                 ; CDE0 20 4F D9
        ldy #$00                   ; CDE3 A0 00   
        lda ($8C),y                ; CDE5 B1 8C   
        sta ($85),y                ; CDE7 91 85   
        iny                        ; CDE9 C8      
        lda ($8C),y                ; CDEA B1 8C   
        sta ($85),y                ; CDEC 91 85   
        iny                        ; CDEE C8      
        lda ($8C),y                ; CDEF B1 8C   
        sta ($85),y                ; CDF1 91 85   
        rts                        ; CDF3 60      
LCDF4:
        jsr STRPRT                 ; CDF4 20 62 CE
        jsr CHRGOT                 ; CDF7 20 B7 00
        beq CRDO                   ; CDFA F0 24   
LCDFC:
        beq LCE27                  ; CDFC F0 29   
        cmp #$C0                   ; CDFE C9 C0    ; "@" (c/ bit 7)
        beq LCE3B                  ; CE00 F0 39   
        cmp #$C3                   ; CE02 C9 C3    ; "C" (c/ bit 7)
        clc                        ; CE04 18      
        beq LCE3B                  ; CE05 F0 34   
        cmp #$2C                   ; CE07 C9 2C    ; ","
        clc                        ; CE09 18      
        beq LCE28                  ; CE0A F0 1C   
        cmp #$3B                   ; CE0C C9 3B    ; ";"
        beq LCE54                  ; CE0E F0 44   
        jsr FRMEVL                 ; CE10 20 A3 D0
        bit $11                    ; CE13 24 11   
        bmi LCDF4                  ; CE15 30 DD    ; laco (volta)
        jsr LE04E                  ; CE17 20 4E E0
        jsr STRLIT                 ; CE1A 20 01 D7
        jmp LCDF4                  ; CE1D 4C F4 CD
CRDO:
        lda #$0D                   ; CE20 A9 0D   
        jsr OUTDO                  ; CE22 20 81 CE
LCE25:
        eor #$FF                   ; CE25 49 FF   
LCE27:
        rts                        ; CE27 60      
LCE28:
        lda $24                    ; CE28 A5 24   
        cmp #$18                   ; CE2A C9 18   
        bcc LCE33                  ; CE2C 90 05   
        jsr CRDO                   ; CE2E 20 20 CE
        bne LCE54                  ; CE31 D0 21   
LCE33:
        adc #$10                   ; CE33 69 10   
        and #$F0                   ; CE35 29 F0    ; "p" (c/ bit 7)
        sta $24                    ; CE37 85 24   
        bcc LCE54                  ; CE39 90 19   
LCE3B:
        php                        ; CE3B 08      
        jsr LDA0F                  ; CE3C 20 0F DA
        cmp #$29                   ; CE3F C9 29    ; ")"
        beq LCE46                  ; CE41 F0 03   
LCE43:
        jmp LD1F1                  ; CE43 4C F1 D1
LCE46:
        plp                        ; CE46 28      
        bcc LCE50                  ; CE47 90 07   
        dex                        ; CE49 CA      
        txa                        ; CE4A 8A      
        sbc $24                    ; CE4B E5 24   
        bcc LCE54                  ; CE4D 90 05   
        tax                        ; CE4F AA      
LCE50:
        inx                        ; CE50 E8      
LCE51:
        dex                        ; CE51 CA      
        bne LCE5A                  ; CE52 D0 06   
LCE54:
        jsr CHRGET                 ; CE54 20 B1 00
        jmp LCDFC                  ; CE57 4C FC CD
LCE5A:
        jsr LCE7C                  ; CE5A 20 7C CE
        bne LCE51                  ; CE5D D0 F2    ; laco (volta)
STROUT:
        jsr STRLIT                 ; CE5F 20 01 D7
STRPRT:
        jsr LD91A                  ; CE62 20 1A D9
        tax                        ; CE65 AA      
        ldy #$00                   ; CE66 A0 00   
        inx                        ; CE68 E8      
LCE69:
        dex                        ; CE69 CA      
        beq LCE27                  ; CE6A F0 BB    ; laco (volta)
        lda ($5E),y                ; CE6C B1 5E   
        jsr OUTDO                  ; CE6E 20 81 CE
        iny                        ; CE71 C8      
        cmp #$0D                   ; CE72 C9 0D   
        bne LCE69                  ; CE74 D0 F3    ; laco (volta)
        jsr LCE25                  ; CE76 20 25 CE
        jmp LCE69                  ; CE79 4C 69 CE
LCE7C:
        lda #$20                   ; CE7C A9 20    ; " "
LCE7E:
        bit $3FA9                  ; CE7E 2C A9 3F
OUTDO:
        ora #$80                   ; CE81 09 80   
        cmp #$A0                   ; CE83 C9 A0    ; " " (c/ bit 7)
        bcc LCE89                  ; CE85 90 02   
        ora $F3                    ; CE87 05 F3   
LCE89:
        jsr COUT                   ; CE89 20 ED FD
        and #$7F                   ; CE8C 29 7F   
        pha                        ; CE8E 48      
        lda $F1                    ; CE8F A5 F1   
        jsr WAIT                   ; CE91 20 A8 FC
        pla                        ; CE94 68      
        rts                        ; CE95 60      
LCE96:
        lda $15                    ; CE96 A5 15   
        beq LCEAC                  ; CE98 F0 12   
        bmi LCEA0                  ; CE9A 30 04   
        ldy #$FF                   ; CE9C A0 FF   
        bne LCEA4                  ; CE9E D0 04   
LCEA0:
        lda DATLIN                 ; CEA0 A5 7B   
        ldy $7C                    ; CEA2 A4 7C   
LCEA4:
        sta CURLIN                 ; CEA4 85 75   
        sty $76                    ; CEA6 84 76   
        jmp LD1F1                  ; CEA8 4C F1 D1
LCEAB:
        pla                        ; CEAB 68      
LCEAC:
        bit $D8                    ; CEAC 24 D8   
        bpl LCEB5                  ; CEAE 10 05   
        ldx #$FE                   ; CEB0 A2 FE    ; "~" (c/ bit 7)
        jmp HANDLERR               ; CEB2 4C 4A E6
LCEB5:
        lda #$17                   ; CEB5 A9 17   
        ldy #$D0                   ; CEB7 A0 D0    ; "P" (c/ bit 7)
        jsr STROUT                 ; CEB9 20 5F CE
        lda OLDTXT                 ; CEBC A5 79   
        ldy $7A                    ; CEBE A4 7A   
        sta $B8                    ; CEC0 85 B8   
        sty $B9                    ; CEC2 84 B9   
        rts                        ; CEC4 60      
        jsr LD620                  ; CEC5 20 20 D6
        ldx #$01                   ; CEC8 A2 01   
        ldy #$02                   ; CECA A0 02   
        lda #$00                   ; CECC A9 00   
        sta $0201                  ; CECE 8D 01 02
        lda #$40                   ; CED1 A9 40    ; "@"
        jsr LCF10                  ; CED3 20 10 CF
        rts                        ; CED6 60      
        cmp #$22                   ; CED7 C9 22    ; """
        bne LCEE9                  ; CED9 D0 0E   
        jsr LD1A9                  ; CEDB 20 A9 D1
        lda #$3B                   ; CEDE A9 3B    ; ";"
        jsr LD1E8                  ; CEE0 20 E8 D1
        jsr STRPRT                 ; CEE3 20 62 CE
        jmp LCEEC                  ; CEE6 4C EC CE
LCEE9:
        jsr LCE7F                  ; CEE9 20 7F CE
LCEEC:
        jsr LD620                  ; CEEC 20 20 D6
        lda #$2C                   ; CEEF A9 2C    ; ","
        sta $01FF                  ; CEF1 8D FF 01
        jsr INLIN                  ; CEF4 20 1B C8
        lda BUFIN                  ; CEF7 AD 00 02
        cmp #$03                   ; CEFA C9 03   
        bne LCF0E                  ; CEFC D0 10   
        jmp LCB88                  ; CEFE 4C 88 CB
LCF01:
        jsr LCE7F                  ; CF01 20 7F CE
        jmp INLIN                  ; CF04 4C 1B C8
        ldx DATPTR                 ; CF07 A6 7D   
        ldy $7E                    ; CF09 A4 7E   
        lda #$98                   ; CF0B A9 98   
LCF0D:
        bit a:$00A9                ; CF0D 2C A9 00
LCF10:
        sta $15                    ; CF10 85 15   
        stx INPPTR                 ; CF12 86 7F   
        sty $80                    ; CF14 84 80   
LCF16:
        jsr PTRGET                 ; CF16 20 03 D3
        sta $85                    ; CF19 85 85   
        sty $86                    ; CF1B 84 86   
        lda $B8                    ; CF1D A5 B8   
        ldy $B9                    ; CF1F A4 B9   
        sta $87                    ; CF21 85 87   
        sty $88                    ; CF23 84 88   
        ldx INPPTR                 ; CF25 A6 7F   
        ldy $80                    ; CF27 A4 80   
        stx $B8                    ; CF29 86 B8   
        sty $B9                    ; CF2B 84 B9   
        jsr CHRGOT                 ; CF2D 20 B7 00
        bne LCF53                  ; CF30 D0 21   
        bit $15                    ; CF32 24 15   
        bvc LCF47                  ; CF34 50 11   
        jsr LF01B                  ; CF36 20 1B F0
        jsr GETCHAR                ; CF39 20 02 FB
        and #$7F                   ; CF3C 29 7F   
        sta BUFIN                  ; CF3E 8D 00 02
        ldx #$FF                   ; CF41 A2 FF   
        ldy #$01                   ; CF43 A0 01   
        bne LCF4F                  ; CF45 D0 08   
LCF47:
        bmi LCFC8                  ; CF47 30 7F   
        jsr LCE7F                  ; CF49 20 7F CE
        jsr LCF01                  ; CF4C 20 01 CF
LCF4F:
        stx $B8                    ; CF4F 86 B8   
        sty $B9                    ; CF51 84 B9   
LCF53:
        jsr CHRGET                 ; CF53 20 B1 00
        bit $11                    ; CF56 24 11   
        bpl LCF8B                  ; CF58 10 31   
        bit $15                    ; CF5A 24 15   
        bvc LCF67                  ; CF5C 50 09   
        inx                        ; CF5E E8      
        stx $B8                    ; CF5F 86 B8   
        lda #$00                   ; CF61 A9 00   
        sta $0D                    ; CF63 85 0D   
        beq LCF73                  ; CF65 F0 0C   
LCF67:
        sta $0D                    ; CF67 85 0D   
        cmp #$22                   ; CF69 C9 22    ; """
        beq LCF74                  ; CF6B F0 07   
        lda #$3A                   ; CF6D A9 3A    ; ":"
        sta $0D                    ; CF6F 85 0D   
        lda #$2C                   ; CF71 A9 2C    ; ","
LCF73:
        clc                        ; CF73 18      
LCF74:
        sta $0E                    ; CF74 85 0E   
        lda $B8                    ; CF76 A5 B8   
        ldy $B9                    ; CF78 A4 B9   
        adc #$00                   ; CF7A 69 00   
        bcc LCF7F                  ; CF7C 90 01   
        iny                        ; CF7E C8      
LCF7F:
        jsr STRLIT2                ; CF7F 20 07 D7
        jsr LDA57                  ; CF82 20 57 DA
        jsr LCDA0                  ; CF85 20 A0 CD
        jmp LCF9A                  ; CF88 4C 9A CF
LCF8B:
        pha                        ; CF8B 48      
        lda BUFIN                  ; CF8C AD 00 02
        beq LCFC1                  ; CF8F F0 30   
LCF91:
        pla                        ; CF91 68      
        jsr FIN                    ; CF92 20 64 DF
        lda $12                    ; CF95 A5 12   
        jsr LCD88                  ; CF97 20 88 CD
LCF9A:
        jsr CHRGOT                 ; CF9A 20 B7 00
        beq LCFA6                  ; CF9D F0 07   
        cmp #$2C                   ; CF9F C9 2C    ; ","
        beq LCFA6                  ; CFA1 F0 03   
        jmp LCE96                  ; CFA3 4C 96 CE
LCFA6:
        lda $B8                    ; CFA6 A5 B8   
        ldy $B9                    ; CFA8 A4 B9   
        sta INPPTR                 ; CFAA 85 7F   
        sty $80                    ; CFAC 84 80   
        lda $87                    ; CFAE A5 87   
        ldy $88                    ; CFB0 A4 88   
        sta $B8                    ; CFB2 85 B8   
        sty $B9                    ; CFB4 84 B9   
        jsr CHRGOT                 ; CFB6 20 B7 00
        beq LCFEE                  ; CFB9 F0 33   
        jsr LD1E6                  ; CFBB 20 E6 D1
        jmp LCF16                  ; CFBE 4C 16 CF
LCFC1:
        lda $15                    ; CFC1 A5 15   
        bne LCF91                  ; CFC3 D0 CC    ; laco (volta)
        jmp LCEAB                  ; CFC5 4C AB CE
LCFC8:
        jsr DATAN                  ; CFC8 20 C8 CC
        iny                        ; CFCB C8      
        tax                        ; CFCC AA      
        bne LCFE1                  ; CFCD D0 12   
        ldx #$24                   ; CFCF A2 24    ; "$"
        iny                        ; CFD1 C8      
        lda ($B8),y                ; CFD2 B1 B8   
        beq LD035                  ; CFD4 F0 5F   
        iny                        ; CFD6 C8      
        lda ($B8),y                ; CFD7 B1 B8   
        sta DATLIN                 ; CFD9 85 7B   
        iny                        ; CFDB C8      
        lda ($B8),y                ; CFDC B1 B8   
        iny                        ; CFDE C8      
        sta $7C                    ; CFDF 85 7C   
LCFE1:
        lda ($B8),y                ; CFE1 B1 B8   
        tax                        ; CFE3 AA      
        jsr ADDON                  ; CFE4 20 BD CC
        cpx #$83                   ; CFE7 E0 83   
        bne LCFC8                  ; CFE9 D0 DD    ; laco (volta)
        jmp LCF53                  ; CFEB 4C 53 CF
LCFEE:
        lda INPPTR                 ; CFEE A5 7F   
        ldy $80                    ; CFF0 A4 80   
        ldx $15                    ; CFF2 A6 15   
        bpl LCFF9                  ; CFF4 10 03   
        jmp LCB73                  ; CFF6 4C 73 CB
LCFF9:
        ldy #$00                   ; CFF9 A0 00   
        lda (INPPTR),y             ; CFFB B1 7F   
        beq LD006                  ; CFFD F0 07   
        lda #$07                   ; CFFF A9 07   
        ldy #$D0                   ; D001 A0 D0    ; "P" (c/ bit 7)
        jmp STROUT                 ; D003 4C 5F CE
LD006:
        rts                        ; D006 60      
        .byte $45,$58,$54,$52,$41,$20,$49,$47         ; D007 |EXTRA IG|
        .byte $4E,$4F,$52,$41,$44,$4F,$0D,$00         ; D00F |NORADO..|
        .byte $52,$45,$44                             ; D017 |RED|
        eor #$47                   ; D01A 49 47    ; "G"
        eor #$54                   ; D01C 49 54    ; "T"
        eor $0D                    ; D01E 45 0D   
        brk                        ; D020 00      
        bne LD027                  ; D021 D0 04   
        ldy #$00                   ; D023 A0 00   
        beq LD02A                  ; D025 F0 03   
LD027:
        jsr PTRGET                 ; D027 20 03 D3
LD02A:
        sta $85                    ; D02A 85 85   
        sty $86                    ; D02C 84 86   
        jsr LC654                  ; D02E 20 54 C6
        beq LD037                  ; D031 F0 04   
        ldx #$00                   ; D033 A2 00   
LD035:
        beq LD0A0                  ; D035 F0 69   
LD037:
        txs                        ; D037 9A      
        inx                        ; D038 E8      
        inx                        ; D039 E8      
        inx                        ; D03A E8      
        inx                        ; D03B E8      
        txa                        ; D03C 8A      
        inx                        ; D03D E8      
        inx                        ; D03E E8      
        inx                        ; D03F E8      
        inx                        ; D040 E8      
        inx                        ; D041 E8      
        inx                        ; D042 E8      
        stx $60                    ; D043 86 60   
        ldy #$01                   ; D045 A0 01   
        jsr MOVFM                  ; D047 20 13 DE
        tsx                        ; D04A BA      
        lda $0109,x                ; D04B BD 09 01
        sta $A2                    ; D04E 85 A2   
        lda $85                    ; D050 A5 85   
        ldy $86                    ; D052 A4 86   
        jsr FADD                   ; D054 20 D8 DA
        jsr LDE41                  ; D057 20 41 DE
        ldy #$01                   ; D05A A0 01   
        jsr LDECE                  ; D05C 20 CE DE
        tsx                        ; D05F BA      
        sec                        ; D060 38      
        sbc $0109,x                ; D061 FD 09 01
        beq LD07D                  ; D064 F0 17   
        lda $010F,x                ; D066 BD 0F 01
        sta CURLIN                 ; D069 85 75   
        lda $0110,x                ; D06B BD 10 01
        sta $76                    ; D06E 85 76   
        lda $0112,x                ; D070 BD 12 01
        sta $B8                    ; D073 85 B8   
        lda $0111,x                ; D075 BD 11 01
        sta $B9                    ; D078 85 B9   
LD07A:
        jmp NEWSTT                 ; D07A 4C EC CA
LD07D:
        txa                        ; D07D 8A      
        adc #$11                   ; D07E 69 11   
        tax                        ; D080 AA      
        txs                        ; D081 9A      
        jsr CHRGOT                 ; D082 20 B7 00
        cmp #$2C                   ; D085 C9 2C    ; ","
        bne LD07A                  ; D087 D0 F1    ; laco (volta)
        jsr CHRGET                 ; D089 20 B1 00
        jsr LD027                  ; D08C 20 27 D0
FRMNUM:
        jsr FRMEVL                 ; D08F 20 A3 D0
CHKNUM:
        clc                        ; D092 18      
        .byte $24                                     ; D093 |$|
CHKSTR:
        sec                        ; D094 38      
CHKVAL:
        bit $11                    ; D095 24 11   
        bmi LD09C                  ; D097 30 03   
        bcs LD09E                  ; D099 B0 03   
LD09B:
        rts                        ; D09B 60      
LD09C:
        bcs LD09B                  ; D09C B0 FD    ; laco (volta)
LD09E:
        ldx #$A4                   ; D09E A2 A4    ; "$" (c/ bit 7)
LD0A0:
        jmp ERROR                  ; D0A0 4C 01 C7
FRMEVL:
        ldx $B8                    ; D0A3 A6 B8   
        bne LD0A9                  ; D0A5 D0 02   
        dec $B9                    ; D0A7 C6 B9   
LD0A9:
        dec $B8                    ; D0A9 C6 B8   
        ldx #$00                   ; D0AB A2 00   
LD0AD:
        bit $48                    ; D0AD 24 48   
        txa                        ; D0AF 8A      
        pha                        ; D0B0 48      
        lda #$01                   ; D0B1 A9 01   
        jsr LC6C5                  ; D0B3 20 C5 C6
        jsr LD188                  ; D0B6 20 88 D1
        lda #$00                   ; D0B9 A9 00   
        sta $89                    ; D0BB 85 89   
LD0BD:
        jsr CHRGOT                 ; D0BD 20 B7 00
LD0C0:
        sec                        ; D0C0 38      
        sbc #$CF                   ; D0C1 E9 CF    ; "O" (c/ bit 7)
        bcc LD0DC                  ; D0C3 90 17   
        cmp #$03                   ; D0C5 C9 03   
        bcs LD0DC                  ; D0C7 B0 13   
        cmp #$01                   ; D0C9 C9 01   
        rol a                      ; D0CB 2A      
        eor #$01                   ; D0CC 49 01   
        eor $89                    ; D0CE 45 89   
        cmp $89                    ; D0D0 C5 89   
        bcc LD135                  ; D0D2 90 61   
        sta $89                    ; D0D4 85 89   
        jsr CHRGET                 ; D0D6 20 B1 00
        jmp LD0C0                  ; D0D9 4C C0 D0
LD0DC:
        ldx $89                    ; D0DC A6 89   
        bne LD10C                  ; D0DE D0 2C   
        bcs LD15D                  ; D0E0 B0 7B   
        adc #$07                   ; D0E2 69 07   
        bcc LD15D                  ; D0E4 90 77   
        adc $11                    ; D0E6 65 11   
        bne LD0ED                  ; D0E8 D0 03   
        jmp CONCAT                 ; D0EA 4C B1 D8
LD0ED:
        adc #$FF                   ; D0ED 69 FF   
        sta $5E                    ; D0EF 85 5E   
        asl a                      ; D0F1 0A      
        adc $5E                    ; D0F2 65 5E   
        tay                        ; D0F4 A8      
LD0F5:
        pla                        ; D0F5 68      
        cmp MATHBL,y               ; D0F6 D9 92 C3
        bcs LD162                  ; D0F9 B0 67   
        jsr CHKNUM                 ; D0FB 20 92 D0
LD0FE:
        pha                        ; D0FE 48      
LD0FF:
        jsr LD125                  ; D0FF 20 25 D1
        pla                        ; D102 68      
        ldy $87                    ; D103 A4 87   
        bpl LD11E                  ; D105 10 17   
        tax                        ; D107 AA      
        beq LD160                  ; D108 F0 56   
        bne LD16B                  ; D10A D0 5F   
LD10C:
        lsr $11                    ; D10C 46 11   
        txa                        ; D10E 8A      
        rol a                      ; D10F 2A      
        ldx $B8                    ; D110 A6 B8   
        bne LD116                  ; D112 D0 02   
        dec $B9                    ; D114 C6 B9   
LD116:
        dec $B8                    ; D116 C6 B8   
        ldy #$1B                   ; D118 A0 1B   
        sta $89                    ; D11A 85 89   
        bne LD0F5                  ; D11C D0 D7    ; laco (volta)
LD11E:
        cmp MATHBL,y               ; D11E D9 92 C3
        bcs LD16B                  ; D121 B0 48   
        bcc LD0FE                  ; D123 90 D9    ; laco (volta)
LD125:
        lda $C394,y                ; D125 B9 94 C3
        pha                        ; D128 48      
        lda $C393,y                ; D129 B9 93 C3
        pha                        ; D12C 48      
        jsr LD138                  ; D12D 20 38 D1
        lda $89                    ; D130 A5 89   
        jmp LD0AE                  ; D132 4C AE D0
LD135:
        jmp LD1F1                  ; D135 4C F1 D1
LD138:
        lda $A2                    ; D138 A5 A2   
        ldx MATHBL,y               ; D13A BE 92 C3
        tay                        ; D13D A8      
        pla                        ; D13E 68      
        sta $5E                    ; D13F 85 5E   
        inc $5E                    ; D141 E6 5E   
        pla                        ; D143 68      
        sta $5F                    ; D144 85 5F   
        tya                        ; D146 98      
        pha                        ; D147 48      
LD148:
        jsr LDE8C                  ; D148 20 8C DE
        lda $A1                    ; D14B A5 A1   
        pha                        ; D14D 48      
        lda $A0                    ; D14E A5 A0   
        pha                        ; D150 48      
        lda $9F                    ; D151 A5 9F   
        pha                        ; D153 48      
        lda $9E                    ; D154 A5 9E   
        pha                        ; D156 48      
        lda $9D                    ; D157 A5 9D   
        pha                        ; D159 48      
        jmp ($005E)                ; D15A 6C 5E 00
LD15D:
        ldy #$FF                   ; D15D A0 FF   
        pla                        ; D15F 68      
LD160:
        beq LD185                  ; D160 F0 23   
LD162:
        cmp #$64                   ; D162 C9 64    ; "d"
        beq LD169                  ; D164 F0 03   
        jsr CHKNUM                 ; D166 20 92 D0
LD169:
        sty $87                    ; D169 84 87   
LD16B:
        pla                        ; D16B 68      
        lsr a                      ; D16C 4A      
        sta $16                    ; D16D 85 16   
        pla                        ; D16F 68      
        sta $A5                    ; D170 85 A5   
        pla                        ; D172 68      
        sta $A6                    ; D173 85 A6   
        pla                        ; D175 68      
        sta $A7                    ; D176 85 A7   
        pla                        ; D178 68      
        sta $A8                    ; D179 85 A8   
        pla                        ; D17B 68      
        sta $A9                    ; D17C 85 A9   
        pla                        ; D17E 68      
        sta $AA                    ; D17F 85 AA   
        eor $A2                    ; D181 45 A2   
        sta $AB                    ; D183 85 AB   
LD185:
        lda $9D                    ; D185 A5 9D   
        rts                        ; D187 60      
LD188:
        lda #$00                   ; D188 A9 00   
        sta $11                    ; D18A 85 11   
LD18C:
        jsr CHRGET                 ; D18C 20 B1 00
        bcs LD194                  ; D18F B0 03   
LD191:
        jmp FIN                    ; D191 4C 64 DF
LD194:
        jsr ISLETC                 ; D194 20 97 D3
        bcs LD1FD                  ; D197 B0 64   
        cmp #$2E                   ; D199 C9 2E    ; "."
        beq LD191                  ; D19B F0 F4    ; laco (volta)
        cmp #$C9                   ; D19D C9 C9    ; "I" (c/ bit 7)
        beq LD1F6                  ; D19F F0 55   
        cmp #$C8                   ; D1A1 C9 C8    ; "H" (c/ bit 7)
        beq LD18C                  ; D1A3 F0 E7    ; laco (volta)
        cmp #$22                   ; D1A5 C9 22    ; """
        bne LD1B8                  ; D1A7 D0 0F   
LD1A9:
        lda $B8                    ; D1A9 A5 B8   
        ldy $B9                    ; D1AB A4 B9   
        adc #$00                   ; D1AD 69 00   
        bcc LD1B2                  ; D1AF 90 01   
        iny                        ; D1B1 C8      
LD1B2:
        jsr STRLIT                 ; D1B2 20 01 D7
        jmp LDA57                  ; D1B5 4C 57 DA
LD1B8:
        cmp #$C6                   ; D1B8 C9 C6    ; "F" (c/ bit 7)
        bne LD1CC                  ; D1BA D0 10   
        ldy #$18                   ; D1BC A0 18   
        bne LD1F8                  ; D1BE D0 38   
        lda $9D                    ; D1C0 A5 9D   
        bne LD1C7                  ; D1C2 D0 03   
        ldy #$01                   ; D1C4 A0 01   
LD1C6:
        bit a:$00A0                ; D1C6 2C A0 00
        jmp SNGFLT                 ; D1C9 4C 1B D6
LD1CC:
        cmp #$C2                   ; D1CC C9 C2    ; "B" (c/ bit 7)
        bne LD1D3                  ; D1CE D0 03   
        jmp LD66E                  ; D1D0 4C 6E D6
LD1D3:
        cmp #$D2                   ; D1D3 C9 D2    ; "R" (c/ bit 7)
        bcc PARCHK                 ; D1D5 90 03   
        jmp LD234                  ; D1D7 4C 34 D2
PARCHK:
        jsr CHKOPN                 ; D1DA 20 E3 D1
        jsr FRMEVL                 ; D1DD 20 A3 D0
CHKCLS:
        lda #$29                   ; D1E0 A9 29    ; ")"
LD1E2:
        bit $28A9                  ; D1E2 2C A9 28
LD1E5:
        bit $2CA9                  ; D1E5 2C A9 2C
LD1E8:
        ldy #$00                   ; D1E8 A0 00   
        cmp ($B8),y                ; D1EA D1 B8   
        bne LD1F1                  ; D1EC D0 03   
        jmp CHRGET                 ; D1EE 4C B1 00
LD1F1:
        ldx #$0C                   ; D1F1 A2 0C   
        jmp ERROR                  ; D1F3 4C 01 C7
LD1F6:
        ldy #$15                   ; D1F6 A0 15   
LD1F8:
        pla                        ; D1F8 68      
        pla                        ; D1F9 68      
        jmp LD0FF                  ; D1FA 4C FF D0
LD1FD:
        jsr PTRGET                 ; D1FD 20 03 D3
        sta $A0                    ; D200 85 A0   
        sty $A1                    ; D202 84 A1   
        ldx $11                    ; D204 A6 11   
        beq LD20D                  ; D206 F0 05   
        ldx #$00                   ; D208 A2 00   
        stx $AC                    ; D20A 86 AC   
        rts                        ; D20C 60      
LD20D:
        ldx $12                    ; D20D A6 12   
        bpl LD21E                  ; D20F 10 0D   
        ldy #$00                   ; D211 A0 00   
        lda ($A0),y                ; D213 B1 A0   
        tax                        ; D215 AA      
        iny                        ; D216 C8      
        lda ($A0),y                ; D217 B1 A0   
        tay                        ; D219 A8      
        txa                        ; D21A 8A      
        jmp GIVAYF                 ; D21B 4C 0C D6
LD21E:
        jmp MOVFM                  ; D21E 4C 13 DE
LD221:
        jsr CHRGET                 ; D221 20 B1 00
        jsr PLOTFNS                ; D224 20 40 E5
        txa                        ; D227 8A      
        ldy $F0                    ; D228 A4 F0   
        jsr SCRN                   ; D22A 20 69 F8
        tay                        ; D22D A8      
        jsr SNGFLT                 ; D22E 20 1B D6
        jmp CHKCLS                 ; D231 4C E0 D1
LD234:
        cmp #$D7                   ; D234 C9 D7    ; "W" (c/ bit 7)
        beq LD221                  ; D236 F0 E9    ; laco (volta)
        asl a                      ; D238 0A      
        pha                        ; D239 48      
        tax                        ; D23A AA      
        jsr CHRGET                 ; D23B 20 B1 00
        cpx #$CF                   ; D23E E0 CF    ; "O" (c/ bit 7)
        bcc LD262                  ; D240 90 20   
        jsr CHKOPN                 ; D242 20 E3 D1
        jsr FRMEVL                 ; D245 20 A3 D0
        jsr LD1E6                  ; D248 20 E6 D1
        jsr CHKSTR                 ; D24B 20 94 D0
        pla                        ; D24E 68      
        tax                        ; D24F AA      
        lda $A1                    ; D250 A5 A1   
        pha                        ; D252 48      
        lda $A0                    ; D253 A5 A0   
        pha                        ; D255 48      
        txa                        ; D256 8A      
        pha                        ; D257 48      
        jsr GTBYT                  ; D258 20 12 DA
        pla                        ; D25B 68      
        tay                        ; D25C A8      
        txa                        ; D25D 8A      
        pha                        ; D25E 48      
        jmp LD267                  ; D25F 4C 67 D2
LD262:
        jsr PARCHK                 ; D262 20 DA D1
        pla                        ; D265 68      
        tay                        ; D266 A8      
LD267:
        lda LC2B2,y                ; D267 B9 B2 C2
        sta $91                    ; D26A 85 91   
        lda $C2B3,y                ; D26C B9 B3 C2
        sta $92                    ; D26F 85 92   
        jsr $0090                  ; D271 20 90 00
        jmp CHKNUM                 ; D274 4C 92 D0
        lda $A5                    ; D277 A5 A5   
        ora $9D                    ; D279 05 9D   
        bne LD288                  ; D27B D0 0B   
        lda $A5                    ; D27D A5 A5   
        beq LD285                  ; D27F F0 04   
        lda $9D                    ; D281 A5 9D   
        bne LD288                  ; D283 D0 03   
LD285:
        ldy #$00                   ; D285 A0 00   
LD287:
        bit $01A0                  ; D287 2C A0 01
        jmp SNGFLT                 ; D28A 4C 1B D6
        jsr CHKVAL                 ; D28D 20 95 D0
        bcs LD2A5                  ; D290 B0 13   
        lda $AA                    ; D292 A5 AA   
        ora #$7F                   ; D294 09 7F   
        and $A6                    ; D296 25 A6   
        sta $A6                    ; D298 85 A6   
        lda #$A5                   ; D29A A9 A5    ; "%" (c/ bit 7)
        ldy #$00                   ; D29C A0 00   
        jsr FCOMP                  ; D29E 20 CC DE
        tax                        ; D2A1 AA      
        jmp LD2D8                  ; D2A2 4C D8 D2
LD2A5:
        lda #$00                   ; D2A5 A9 00   
        sta $11                    ; D2A7 85 11   
        dec $89                    ; D2A9 C6 89   
        jsr LD91A                  ; D2AB 20 1A D9
        sta $9D                    ; D2AE 85 9D   
        stx $9E                    ; D2B0 86 9E   
        sty $9F                    ; D2B2 84 9F   
        lda $A8                    ; D2B4 A5 A8   
        ldy $A9                    ; D2B6 A4 A9   
        jsr FRETMP                 ; D2B8 20 1E D9
        stx $A8                    ; D2BB 86 A8   
        sty $A9                    ; D2BD 84 A9   
        tax                        ; D2BF AA      
        sec                        ; D2C0 38      
        sbc $9D                    ; D2C1 E5 9D   
        beq LD2CD                  ; D2C3 F0 08   
        lda #$01                   ; D2C5 A9 01   
        bcc LD2CD                  ; D2C7 90 04   
        ldx $9D                    ; D2C9 A6 9D   
        lda #$FF                   ; D2CB A9 FF   
LD2CD:
        sta $A2                    ; D2CD 85 A2   
        ldy #$FF                   ; D2CF A0 FF   
        inx                        ; D2D1 E8      
LD2D2:
        iny                        ; D2D2 C8      
        dex                        ; D2D3 CA      
        bne LD2DD                  ; D2D4 D0 07   
        ldx $A2                    ; D2D6 A6 A2   
LD2D8:
        bmi LD2E9                  ; D2D8 30 0F   
        clc                        ; D2DA 18      
        bcc LD2E9                  ; D2DB 90 0C   
LD2DD:
        lda ($A8),y                ; D2DD B1 A8   
        cmp ($9E),y                ; D2DF D1 9E   
        beq LD2D2                  ; D2E1 F0 EF    ; laco (volta)
        ldx #$FF                   ; D2E3 A2 FF   
        bcs LD2E9                  ; D2E5 B0 02   
        ldx #$01                   ; D2E7 A2 01   
LD2E9:
        inx                        ; D2E9 E8      
        txa                        ; D2EA 8A      
        rol a                      ; D2EB 2A      
        and $16                    ; D2EC 25 16   
        beq LD2F2                  ; D2EE F0 02   
        lda #$01                   ; D2F0 A9 01   
LD2F2:
        jmp FLOAT                  ; D2F2 4C AD DE
        .byte $60                                     ; D2F5 |`|
LD2F6:
        jsr LD1E6                  ; D2F6 20 E6 D1
        tax                        ; D2F9 AA      
        jsr LD308                  ; D2FA 20 08 D3
        jsr CHRGOT                 ; D2FD 20 B7 00
        bne LD2F6                  ; D300 D0 F4    ; laco (volta)
        rts                        ; D302 60      
PTRGET:
        ldx #$00                   ; D303 A2 00   
        jsr CHRGOT                 ; D305 20 B7 00
LD308:
        stx $10                    ; D308 86 10   
LD30A:
        sta $81                    ; D30A 85 81   
        jsr CHRGOT                 ; D30C 20 B7 00
        jsr ISLETC                 ; D30F 20 97 D3
        bcs LD317                  ; D312 B0 03   
LD314:
        jmp LD1F1                  ; D314 4C F1 D1
LD317:
        ldx #$00                   ; D317 A2 00   
        stx $11                    ; D319 86 11   
        stx $12                    ; D31B 86 12   
        jmp LD321                  ; D31D 4C 21 D3
        .byte $00                                     ; D320 |.|
LD321:
        jsr CHRGET                 ; D321 20 B1 00
        bcc LD32B                  ; D324 90 05   
        jsr ISLETC                 ; D326 20 97 D3
        bcc LD336                  ; D329 90 0B   
LD32B:
        tax                        ; D32B AA      
LD32C:
        jsr CHRGET                 ; D32C 20 B1 00
        bcc LD32C                  ; D32F 90 FB    ; laco (volta)
        jsr ISLETC                 ; D331 20 97 D3
        bcs LD32C                  ; D334 B0 F6    ; laco (volta)
LD336:
        cmp #$24                   ; D336 C9 24    ; "$"
        bne LD340                  ; D338 D0 06   
        lda #$FF                   ; D33A A9 FF   
        sta $11                    ; D33C 85 11   
        bne LD350                  ; D33E D0 10   
LD340:
        cmp #$25                   ; D340 C9 25    ; "%"
        bne LD357                  ; D342 D0 13   
        lda $14                    ; D344 A5 14   
        bmi LD314                  ; D346 30 CC    ; laco (volta)
        lda #$80                   ; D348 A9 80   
        sta $12                    ; D34A 85 12   
        ora $81                    ; D34C 05 81   
        sta $81                    ; D34E 85 81   
LD350:
        txa                        ; D350 8A      
        ora #$80                   ; D351 09 80   
        tax                        ; D353 AA      
        jsr CHRGET                 ; D354 20 B1 00
LD357:
        stx $82                    ; D357 86 82   
        sec                        ; D359 38      
        ora $14                    ; D35A 05 14   
        sbc #$28                   ; D35C E9 28    ; "("
        bne LD363                  ; D35E D0 03   
LD360:
        jmp LD438                  ; D360 4C 38 D4
LD363:
        bit $14                    ; D363 24 14   
        bmi LD369                  ; D365 30 02   
        bvs LD360                  ; D367 70 F7    ; laco (volta)
LD369:
        lda #$00                   ; D369 A9 00   
        sta $14                    ; D36B 85 14   
        lda VARTAB                 ; D36D A5 69   
        ldx $6A                    ; D36F A6 6A   
        ldy #$00                   ; D371 A0 00   
LD373:
        stx $9C                    ; D373 86 9C   
LD375:
        sta $9B                    ; D375 85 9B   
        cpx $6C                    ; D377 E4 6C   
        bne LD37F                  ; D379 D0 04   
        cmp ARYTAB                 ; D37B C5 6B   
        beq LD3A1                  ; D37D F0 22   
LD37F:
        lda $81                    ; D37F A5 81   
        cmp ($9B),y                ; D381 D1 9B   
        bne LD38D                  ; D383 D0 08   
        lda $82                    ; D385 A5 82   
        iny                        ; D387 C8      
        cmp ($9B),y                ; D388 D1 9B   
        beq LD3F8                  ; D38A F0 6C   
        dey                        ; D38C 88      
LD38D:
        clc                        ; D38D 18      
        lda $9B                    ; D38E A5 9B   
        adc #$07                   ; D390 69 07   
        bcc LD375                  ; D392 90 E1    ; laco (volta)
        inx                        ; D394 E8      
        bne LD373                  ; D395 D0 DC    ; laco (volta)
ISLETC:
        cmp #$41                   ; D397 C9 41    ; "A"
        bcc LD3A0                  ; D399 90 05   
        sbc #$5B                   ; D39B E9 5B    ; "["
        sec                        ; D39D 38      
        sbc #$A5                   ; D39E E9 A5    ; "%" (c/ bit 7)
LD3A0:
        rts                        ; D3A0 60      
LD3A1:
        pla                        ; D3A1 68      
        pha                        ; D3A2 48      
        cmp #$FC                   ; D3A3 C9 FC    ; "|" (c/ bit 7)
        bne LD3B6                  ; D3A5 D0 0F   
        tsx                        ; D3A7 BA      
        lda $0102,x                ; D3A8 BD 02 01
        cmp #$D1                   ; D3AB C9 D1    ; "Q" (c/ bit 7)
        bne LD3B6                  ; D3AD D0 07   
        lda #$B4                   ; D3AF A9 B4    ; "4" (c/ bit 7)
        ldy #$D3                   ; D3B1 A0 D3    ; "S" (c/ bit 7)
        rts                        ; D3B3 60      
        .byte $00,$00                                 ; D3B4 |..|
LD3B6:
        lda ARYTAB                 ; D3B6 A5 6B   
        ldy $6C                    ; D3B8 A4 6C   
        sta $9B                    ; D3BA 85 9B   
        sty $9C                    ; D3BC 84 9C   
        lda STREND                 ; D3BE A5 6D   
        ldy $6E                    ; D3C0 A4 6E   
        sta $96                    ; D3C2 85 96   
        sty $97                    ; D3C4 84 97   
        clc                        ; D3C6 18      
        adc #$07                   ; D3C7 69 07   
        bcc LD3CC                  ; D3C9 90 01   
        iny                        ; D3CB C8      
LD3CC:
        sta $94                    ; D3CC 85 94   
        sty $95                    ; D3CE 84 95   
        jsr BLTU                   ; D3D0 20 82 C6
        lda $94                    ; D3D3 A5 94   
        ldy $95                    ; D3D5 A4 95   
        iny                        ; D3D7 C8      
        sta ARYTAB                 ; D3D8 85 6B   
        sty $6C                    ; D3DA 84 6C   
        ldy #$00                   ; D3DC A0 00   
        lda $81                    ; D3DE A5 81   
        sta ($9B),y                ; D3E0 91 9B   
        iny                        ; D3E2 C8      
        lda $82                    ; D3E3 A5 82   
        sta ($9B),y                ; D3E5 91 9B   
        lda #$00                   ; D3E7 A9 00   
        iny                        ; D3E9 C8      
        sta ($9B),y                ; D3EA 91 9B   
        iny                        ; D3EC C8      
        sta ($9B),y                ; D3ED 91 9B   
        iny                        ; D3EF C8      
        sta ($9B),y                ; D3F0 91 9B   
        iny                        ; D3F2 C8      
        sta ($9B),y                ; D3F3 91 9B   
        iny                        ; D3F5 C8      
        sta ($9B),y                ; D3F6 91 9B   
LD3F8:
        lda $9B                    ; D3F8 A5 9B   
        clc                        ; D3FA 18      
        adc #$02                   ; D3FB 69 02   
        ldy $9C                    ; D3FD A4 9C   
        bcc LD402                  ; D3FF 90 01   
        iny                        ; D401 C8      
LD402:
        sta $83                    ; D402 85 83   
        sty $84                    ; D404 84 84   
        rts                        ; D406 60      
LD407:
        lda $0F                    ; D407 A5 0F   
LD409:
        asl a                      ; D409 0A      
        adc #$05                   ; D40A 69 05   
        adc $9B                    ; D40C 65 9B   
        ldy $9C                    ; D40E A4 9C   
        bcc LD413                  ; D410 90 01   
        iny                        ; D412 C8      
LD413:
        sta $94                    ; D413 85 94   
        sty $95                    ; D415 84 95   
        rts                        ; D417 60      
        .byte $90,$80,$00,$00                         ; D418 |....|
LD41C:
        jsr CHRGET                 ; D41C 20 B1 00
        jsr FRMNUM                 ; D41F 20 8F D0
LD422:
        lda $A2                    ; D422 A5 A2   
        bmi LD433                  ; D424 30 0D   
AYINT:
        lda $9D                    ; D426 A5 9D   
        cmp #$90                   ; D428 C9 90   
        bcc LD435                  ; D42A 90 09   
        lda #$18                   ; D42C A9 18   
        ldy #$D4                   ; D42E A0 D4    ; "T" (c/ bit 7)
        jsr FCOMP                  ; D430 20 CC DE
LD433:
        bne LD4B3                  ; D433 D0 7E   
LD435:
        jmp QINT                   ; D435 4C 0C DF
LD438:
        lda $14                    ; D438 A5 14   
        bne LD483                  ; D43A D0 47   
        lda $10                    ; D43C A5 10   
        ora $12                    ; D43E 05 12   
        pha                        ; D440 48      
        lda $11                    ; D441 A5 11   
        pha                        ; D443 48      
        ldy #$00                   ; D444 A0 00   
LD446:
        tya                        ; D446 98      
        pha                        ; D447 48      
        lda $82                    ; D448 A5 82   
        pha                        ; D44A 48      
        lda $81                    ; D44B A5 81   
        pha                        ; D44D 48      
        jsr LD41C                  ; D44E 20 1C D4
        pla                        ; D451 68      
        sta $81                    ; D452 85 81   
        pla                        ; D454 68      
        sta $82                    ; D455 85 82   
        pla                        ; D457 68      
        tay                        ; D458 A8      
        tsx                        ; D459 BA      
        lda $0102,x                ; D45A BD 02 01
        pha                        ; D45D 48      
        lda $0101,x                ; D45E BD 01 01
        pha                        ; D461 48      
        lda $A0                    ; D462 A5 A0   
        sta $0102,x                ; D464 9D 02 01
        lda $A1                    ; D467 A5 A1   
        sta $0101,x                ; D469 9D 01 01
        iny                        ; D46C C8      
        jsr CHRGOT                 ; D46D 20 B7 00
        cmp #$2C                   ; D470 C9 2C    ; ","
        beq LD446                  ; D472 F0 D2    ; laco (volta)
        sty $0F                    ; D474 84 0F   
        jsr CHKCLS                 ; D476 20 E0 D1
        pla                        ; D479 68      
        sta $11                    ; D47A 85 11   
        pla                        ; D47C 68      
        sta $12                    ; D47D 85 12   
        and #$7F                   ; D47F 29 7F   
        sta $10                    ; D481 85 10   
LD483:
        ldx ARYTAB                 ; D483 A6 6B   
        lda $6C                    ; D485 A5 6C   
LD487:
        stx $9B                    ; D487 86 9B   
        sta $9C                    ; D489 85 9C   
        cmp $6E                    ; D48B C5 6E   
        bne LD493                  ; D48D D0 04   
        cpx STREND                 ; D48F E4 6D   
        beq LD4D2                  ; D491 F0 3F   
LD493:
        ldy #$00                   ; D493 A0 00   
        lda ($9B),y                ; D495 B1 9B   
        iny                        ; D497 C8      
        cmp $81                    ; D498 C5 81   
        bne LD4A2                  ; D49A D0 06   
        lda $82                    ; D49C A5 82   
        cmp ($9B),y                ; D49E D1 9B   
        beq LD4B8                  ; D4A0 F0 16   
LD4A2:
        iny                        ; D4A2 C8      
        lda ($9B),y                ; D4A3 B1 9B   
        clc                        ; D4A5 18      
        adc $9B                    ; D4A6 65 9B   
        tax                        ; D4A8 AA      
        iny                        ; D4A9 C8      
        lda ($9B),y                ; D4AA B1 9B   
        adc $9C                    ; D4AC 65 9C   
        bcc LD487                  ; D4AE 90 D7    ; laco (volta)
LD4B0:
        ldx #$69                   ; D4B0 A2 69    ; "i"
        .byte $2C                                     ; D4B2 |,|
LD4B3:
        ldx #$34                   ; D4B3 A2 34    ; "4"
LD4B5:
        jmp ERROR                  ; D4B5 4C 01 C7
LD4B8:
        ldx #$76                   ; D4B8 A2 76    ; "v"
        lda $10                    ; D4BA A5 10   
        bne LD4B5                  ; D4BC D0 F7    ; laco (volta)
        lda $14                    ; D4BE A5 14   
        beq LD4C4                  ; D4C0 F0 02   
        sec                        ; D4C2 38      
        rts                        ; D4C3 60      
LD4C4:
        jsr LD407                  ; D4C4 20 07 D4
        lda $0F                    ; D4C7 A5 0F   
        ldy #$04                   ; D4C9 A0 04   
        cmp ($9B),y                ; D4CB D1 9B   
        bne LD4B0                  ; D4CD D0 E1    ; laco (volta)
        jmp LD565                  ; D4CF 4C 65 D5
LD4D2:
        lda $14                    ; D4D2 A5 14   
        beq LD4DB                  ; D4D4 F0 05   
        ldx #$24                   ; D4D6 A2 24    ; "$"
        jmp ERROR                  ; D4D8 4C 01 C7
LD4DB:
        jsr LD407                  ; D4DB 20 07 D4
        jsr REASON                 ; D4DE 20 D2 C6
        lda #$00                   ; D4E1 A9 00   
        tay                        ; D4E3 A8      
        sta $AE                    ; D4E4 85 AE   
        ldx #$05                   ; D4E6 A2 05   
        lda $81                    ; D4E8 A5 81   
        sta ($9B),y                ; D4EA 91 9B   
        bpl LD4EF                  ; D4EC 10 01   
        dex                        ; D4EE CA      
LD4EF:
        iny                        ; D4EF C8      
        lda $82                    ; D4F0 A5 82   
        sta ($9B),y                ; D4F2 91 9B   
        bpl LD4F8                  ; D4F4 10 02   
        dex                        ; D4F6 CA      
        dex                        ; D4F7 CA      
LD4F8:
        stx $AD                    ; D4F8 86 AD   
        lda $0F                    ; D4FA A5 0F   
        iny                        ; D4FC C8      
        iny                        ; D4FD C8      
        iny                        ; D4FE C8      
        sta ($9B),y                ; D4FF 91 9B   
LD501:
        ldx #$0B                   ; D501 A2 0B   
        lda #$00                   ; D503 A9 00   
        bit $10                    ; D505 24 10   
        bvc LD511                  ; D507 50 08   
        pla                        ; D509 68      
        clc                        ; D50A 18      
        adc #$01                   ; D50B 69 01   
        tax                        ; D50D AA      
        pla                        ; D50E 68      
        adc #$00                   ; D50F 69 00   
LD511:
        iny                        ; D511 C8      
        sta ($9B),y                ; D512 91 9B   
        iny                        ; D514 C8      
        txa                        ; D515 8A      
        sta ($9B),y                ; D516 91 9B   
        jsr LD5C7                  ; D518 20 C7 D5
        stx $AD                    ; D51B 86 AD   
        sta $AE                    ; D51D 85 AE   
        ldy $5E                    ; D51F A4 5E   
        dec $0F                    ; D521 C6 0F   
        bne LD501                  ; D523 D0 DC    ; laco (volta)
        adc $95                    ; D525 65 95   
        bcs LD586                  ; D527 B0 5D   
        sta $95                    ; D529 85 95   
        tay                        ; D52B A8      
        txa                        ; D52C 8A      
        adc $94                    ; D52D 65 94   
        bcc LD534                  ; D52F 90 03   
        iny                        ; D531 C8      
        beq LD586                  ; D532 F0 52   
LD534:
        jsr REASON                 ; D534 20 D2 C6
        sta STREND                 ; D537 85 6D   
        sty $6E                    ; D539 84 6E   
        lda #$00                   ; D53B A9 00   
        inc $AE                    ; D53D E6 AE   
        ldy $AD                    ; D53F A4 AD   
        beq LD548                  ; D541 F0 05   
LD543:
        dey                        ; D543 88      
        sta ($94),y                ; D544 91 94   
        bne LD543                  ; D546 D0 FB    ; laco (volta)
LD548:
        dec $95                    ; D548 C6 95   
        dec $AE                    ; D54A C6 AE   
        bne LD543                  ; D54C D0 F5    ; laco (volta)
        inc $95                    ; D54E E6 95   
        sec                        ; D550 38      
        lda STREND                 ; D551 A5 6D   
        sbc $9B                    ; D553 E5 9B   
        ldy #$02                   ; D555 A0 02   
        sta ($9B),y                ; D557 91 9B   
        lda $6E                    ; D559 A5 6E   
        iny                        ; D55B C8      
        sbc $9C                    ; D55C E5 9C   
        sta ($9B),y                ; D55E 91 9B   
        lda $10                    ; D560 A5 10   
        bne LD5C6                  ; D562 D0 62   
        iny                        ; D564 C8      
LD565:
        lda ($9B),y                ; D565 B1 9B   
        sta $0F                    ; D567 85 0F   
        lda #$00                   ; D569 A9 00   
        sta $AD                    ; D56B 85 AD   
LD56D:
        sta $AE                    ; D56D 85 AE   
        iny                        ; D56F C8      
        pla                        ; D570 68      
        tax                        ; D571 AA      
        sta $A0                    ; D572 85 A0   
        pla                        ; D574 68      
        sta $A1                    ; D575 85 A1   
        cmp ($9B),y                ; D577 D1 9B   
        bcc LD589                  ; D579 90 0E   
        bne LD583                  ; D57B D0 06   
        iny                        ; D57D C8      
        txa                        ; D57E 8A      
        cmp ($9B),y                ; D57F D1 9B   
        bcc LD58A                  ; D581 90 07   
LD583:
        jmp LD4B0                  ; D583 4C B0 D4
LD586:
        jmp LC6FF                  ; D586 4C FF C6
LD589:
        iny                        ; D589 C8      
LD58A:
        lda $AE                    ; D58A A5 AE   
        ora $AD                    ; D58C 05 AD   
        clc                        ; D58E 18      
        beq LD59B                  ; D58F F0 0A   
        jsr LD5C7                  ; D591 20 C7 D5
        txa                        ; D594 8A      
        adc $A0                    ; D595 65 A0   
        tax                        ; D597 AA      
        tya                        ; D598 98      
        ldy $5E                    ; D599 A4 5E   
LD59B:
        adc $A1                    ; D59B 65 A1   
        stx $AD                    ; D59D 86 AD   
        dec $0F                    ; D59F C6 0F   
        bne LD56D                  ; D5A1 D0 CA    ; laco (volta)
        sta $AE                    ; D5A3 85 AE   
        ldx #$05                   ; D5A5 A2 05   
        lda $81                    ; D5A7 A5 81   
        bpl LD5AC                  ; D5A9 10 01   
        dex                        ; D5AB CA      
LD5AC:
        lda $82                    ; D5AC A5 82   
        bpl LD5B2                  ; D5AE 10 02   
        dex                        ; D5B0 CA      
        dex                        ; D5B1 CA      
LD5B2:
        stx $64                    ; D5B2 86 64   
        lda #$00                   ; D5B4 A9 00   
        jsr LD5D0                  ; D5B6 20 D0 D5
        txa                        ; D5B9 8A      
        adc $94                    ; D5BA 65 94   
        sta $83                    ; D5BC 85 83   
        tya                        ; D5BE 98      
        adc $95                    ; D5BF 65 95   
        sta $84                    ; D5C1 85 84   
        tay                        ; D5C3 A8      
        lda $83                    ; D5C4 A5 83   
LD5C6:
        rts                        ; D5C6 60      
LD5C7:
        sty $5E                    ; D5C7 84 5E   
        lda ($9B),y                ; D5C9 B1 9B   
        sta $64                    ; D5CB 85 64   
        dey                        ; D5CD 88      
        lda ($9B),y                ; D5CE B1 9B   
LD5D0:
        sta $65                    ; D5D0 85 65   
        lda #$10                   ; D5D2 A9 10   
        sta $99                    ; D5D4 85 99   
        ldx #$00                   ; D5D6 A2 00   
        ldy #$00                   ; D5D8 A0 00   
LD5DA:
        txa                        ; D5DA 8A      
        asl a                      ; D5DB 0A      
        tax                        ; D5DC AA      
        tya                        ; D5DD 98      
        rol a                      ; D5DE 2A      
        tay                        ; D5DF A8      
        bcs LD586                  ; D5E0 B0 A4    ; laco (volta)
        asl $AD                    ; D5E2 06 AD   
        rol $AE                    ; D5E4 26 AE   
        bcc LD5F3                  ; D5E6 90 0B   
        clc                        ; D5E8 18      
        txa                        ; D5E9 8A      
        adc $64                    ; D5EA 65 64   
        tax                        ; D5EC AA      
        tya                        ; D5ED 98      
        adc $65                    ; D5EE 65 65   
        tay                        ; D5F0 A8      
        bcs LD586                  ; D5F1 B0 93    ; laco (volta)
LD5F3:
        dec $99                    ; D5F3 C6 99   
        bne LD5DA                  ; D5F5 D0 E3    ; laco (volta)
        rts                        ; D5F7 60      
        lda $11                    ; D5F8 A5 11   
        beq LD5FF                  ; D5FA F0 03   
        jsr LD91A                  ; D5FC 20 1A D9
LD5FF:
        jsr GARBAG                 ; D5FF 20 9E D7
        sec                        ; D602 38      
        lda FRETOP                 ; D603 A5 6F   
        sbc STREND                 ; D605 E5 6D   
        tay                        ; D607 A8      
        lda $70                    ; D608 A5 70   
        sbc $6E                    ; D60A E5 6E   
GIVAYF:
        ldx #$00                   ; D60C A2 00   
        stx $11                    ; D60E 86 11   
        sta $9E                    ; D610 85 9E   
        sty $9F                    ; D612 84 9F   
        ldx #$90                   ; D614 A2 90   
        jmp LDEB5                  ; D616 4C B5 DE
        ldy $24                    ; D619 A4 24   
SNGFLT:
        lda #$00                   ; D61B A9 00   
        sec                        ; D61D 38      
        beq GIVAYF                 ; D61E F0 EC    ; laco (volta)
LD620:
        ldx $76                    ; D620 A6 76   
        inx                        ; D622 E8      
        bne LD5C6                  ; D623 D0 A1    ; laco (volta)
        ldx #$96                   ; D625 A2 96   
LD627:
        bit LDDA2                  ; D627 2C A2 DD
        jmp ERROR                  ; D62A 4C 01 C7
        jsr LD65B                  ; D62D 20 5B D6
        jsr LD620                  ; D630 20 20 D6
        jsr CHKOPN                 ; D633 20 E3 D1
        lda #$80                   ; D636 A9 80   
        sta $14                    ; D638 85 14   
        jsr PTRGET                 ; D63A 20 03 D3
        jsr CHKNUM                 ; D63D 20 92 D0
        jsr CHKCLS                 ; D640 20 E0 D1
        lda #$D0                   ; D643 A9 D0    ; "P" (c/ bit 7)
        jsr LD1E8                  ; D645 20 E8 D1
        pha                        ; D648 48      
        lda $84                    ; D649 A5 84   
        pha                        ; D64B 48      
        lda $83                    ; D64C A5 83   
        pha                        ; D64E 48      
        lda $B9                    ; D64F A5 B9   
        pha                        ; D651 48      
        lda $B8                    ; D652 A5 B8   
        pha                        ; D654 48      
        jsr DATA                   ; D655 20 BA CC
        jmp LD6C9                  ; D658 4C C9 D6
LD65B:
        lda #$C2                   ; D65B A9 C2    ; "B" (c/ bit 7)
        jsr LD1E8                  ; D65D 20 E8 D1
        ora #$80                   ; D660 09 80   
        sta $14                    ; D662 85 14   
        jsr LD30A                  ; D664 20 0A D3
        sta $8A                    ; D667 85 8A   
        sty $8B                    ; D669 84 8B   
        jmp CHKNUM                 ; D66B 4C 92 D0
LD66E:
        jsr LD65B                  ; D66E 20 5B D6
        lda $8B                    ; D671 A5 8B   
        pha                        ; D673 48      
        lda $8A                    ; D674 A5 8A   
        pha                        ; D676 48      
        jsr PARCHK                 ; D677 20 DA D1
        jsr CHKNUM                 ; D67A 20 92 D0
        pla                        ; D67D 68      
        sta $8A                    ; D67E 85 8A   
        pla                        ; D680 68      
        sta $8B                    ; D681 85 8B   
        ldy #$02                   ; D683 A0 02   
        lda ($8A),y                ; D685 B1 8A   
        sta $83                    ; D687 85 83   
        tax                        ; D689 AA      
        iny                        ; D68A C8      
        lda ($8A),y                ; D68B B1 8A   
        beq LD628                  ; D68D F0 99    ; laco (volta)
        sta $84                    ; D68F 85 84   
        iny                        ; D691 C8      
LD692:
        lda ($83),y                ; D692 B1 83   
        pha                        ; D694 48      
        dey                        ; D695 88      
        bpl LD692                  ; D696 10 FA    ; laco (volta)
        ldy $84                    ; D698 A4 84   
        jsr MOVMF                  ; D69A 20 45 DE
        lda $B9                    ; D69D A5 B9   
        pha                        ; D69F 48      
        lda $B8                    ; D6A0 A5 B8   
        pha                        ; D6A2 48      
        lda ($8A),y                ; D6A3 B1 8A   
        sta $B8                    ; D6A5 85 B8   
        iny                        ; D6A7 C8      
        lda ($8A),y                ; D6A8 B1 8A   
        sta $B9                    ; D6AA 85 B9   
        lda $84                    ; D6AC A5 84   
        pha                        ; D6AE 48      
        lda $83                    ; D6AF A5 83   
        pha                        ; D6B1 48      
        jsr FRMNUM                 ; D6B2 20 8F D0
        pla                        ; D6B5 68      
        sta $8A                    ; D6B6 85 8A   
        pla                        ; D6B8 68      
        sta $8B                    ; D6B9 85 8B   
        jsr CHRGOT                 ; D6BB 20 B7 00
        beq LD6C3                  ; D6BE F0 03   
        jmp LD1F1                  ; D6C0 4C F1 D1
LD6C3:
        pla                        ; D6C3 68      
        sta $B8                    ; D6C4 85 B8   
        pla                        ; D6C6 68      
        sta $B9                    ; D6C7 85 B9   
LD6C9:
        ldy #$00                   ; D6C9 A0 00   
        pla                        ; D6CB 68      
        sta ($8A),y                ; D6CC 91 8A   
        pla                        ; D6CE 68      
        iny                        ; D6CF C8      
        sta ($8A),y                ; D6D0 91 8A   
        pla                        ; D6D2 68      
        iny                        ; D6D3 C8      
        sta ($8A),y                ; D6D4 91 8A   
        pla                        ; D6D6 68      
        iny                        ; D6D7 C8      
        sta ($8A),y                ; D6D8 91 8A   
        pla                        ; D6DA 68      
        iny                        ; D6DB C8      
        sta ($8A),y                ; D6DC 91 8A   
        rts                        ; D6DE 60      
        jsr CHKNUM                 ; D6DF 20 92 D0
        ldy #$00                   ; D6E2 A0 00   
        jsr LE050                  ; D6E4 20 50 E0
        pla                        ; D6E7 68      
        pla                        ; D6E8 68      
        lda #$FF                   ; D6E9 A9 FF   
        ldy #$00                   ; D6EB A0 00   
        beq STRLIT                 ; D6ED F0 12   
STRINI:
        ldx $A0                    ; D6EF A6 A0   
        ldy $A1                    ; D6F1 A4 A1   
        stx $8C                    ; D6F3 86 8C   
        sty $8D                    ; D6F5 84 8D   
LD6F7:
        jsr GETSPA                 ; D6F7 20 6C D7
        stx $9E                    ; D6FA 86 9E   
        sty $9F                    ; D6FC 84 9F   
        sta $9D                    ; D6FE 85 9D   
        rts                        ; D700 60      
STRLIT:
        ldx #$22                   ; D701 A2 22    ; """
        stx $0D                    ; D703 86 0D   
        stx $0E                    ; D705 86 0E   
STRLIT2:
        sta $AB                    ; D707 85 AB   
        sty $AC                    ; D709 84 AC   
        sta $9E                    ; D70B 85 9E   
        sty $9F                    ; D70D 84 9F   
        ldy #$FF                   ; D70F A0 FF   
LD711:
        iny                        ; D711 C8      
        lda ($AB),y                ; D712 B1 AB   
        beq LD722                  ; D714 F0 0C   
        cmp $0D                    ; D716 C5 0D   
        beq LD71E                  ; D718 F0 04   
        cmp $0E                    ; D71A C5 0E   
        bne LD711                  ; D71C D0 F3    ; laco (volta)
LD71E:
        cmp #$22                   ; D71E C9 22    ; """
        beq LD723                  ; D720 F0 01   
LD722:
        clc                        ; D722 18      
LD723:
        sty $9D                    ; D723 84 9D   
        tya                        ; D725 98      
        adc $AB                    ; D726 65 AB   
        sta $AD                    ; D728 85 AD   
        ldx $AC                    ; D72A A6 AC   
        bcc LD72F                  ; D72C 90 01   
        inx                        ; D72E E8      
LD72F:
        stx $AE                    ; D72F 86 AE   
        lda $AC                    ; D731 A5 AC   
        beq LD739                  ; D733 F0 04   
        cmp #$02                   ; D735 C9 02   
        bne LD744                  ; D737 D0 0B   
LD739:
        tya                        ; D739 98      
        jsr STRINI                 ; D73A 20 EF D6
        ldx $AB                    ; D73D A6 AB   
        ldy $AC                    ; D73F A4 AC   
        jsr MOVSTR                 ; D741 20 FC D8
LD744:
        ldx $52                    ; D744 A6 52   
        cpx #$5E                   ; D746 E0 5E    ; "^"
        bne LD74F                  ; D748 D0 05   
        ldx #$BD                   ; D74A A2 BD    ; "=" (c/ bit 7)
LD74C:
        jmp ERROR                  ; D74C 4C 01 C7
LD74F:
        lda $9D                    ; D74F A5 9D   
        sta $00,x                  ; D751 95 00   
        lda $9E                    ; D753 A5 9E   
        sta $01,x                  ; D755 95 01   
        lda $9F                    ; D757 A5 9F   
        sta $02,x                  ; D759 95 02   
        ldy #$00                   ; D75B A0 00   
        stx $A0                    ; D75D 86 A0   
        sty $A1                    ; D75F 84 A1   
        dey                        ; D761 88      
        sty $11                    ; D762 84 11   
        stx $53                    ; D764 86 53   
        inx                        ; D766 E8      
        inx                        ; D767 E8      
        inx                        ; D768 E8      
        stx $52                    ; D769 86 52   
        rts                        ; D76B 60      
GETSPA:
        lsr $13                    ; D76C 46 13   
LD76E:
        pha                        ; D76E 48      
        eor #$FF                   ; D76F 49 FF   
        sec                        ; D771 38      
        adc FRETOP                 ; D772 65 6F   
        ldy $70                    ; D774 A4 70   
        bcs LD779                  ; D776 B0 01   
        dey                        ; D778 88      
LD779:
        cpy $6E                    ; D779 C4 6E   
        bcc LD78E                  ; D77B 90 11   
        bne LD783                  ; D77D D0 04   
        cmp STREND                 ; D77F C5 6D   
        bcc LD78E                  ; D781 90 0B   
LD783:
        sta FRETOP                 ; D783 85 6F   
        sty $70                    ; D785 84 70   
        sta $71                    ; D787 85 71   
        sty $72                    ; D789 84 72   
        tax                        ; D78B AA      
        pla                        ; D78C 68      
        rts                        ; D78D 60      
LD78E:
        ldx #$4D                   ; D78E A2 4D    ; "M"
        lda $13                    ; D790 A5 13   
        bmi LD74C                  ; D792 30 B8    ; laco (volta)
        jsr GARBAG                 ; D794 20 9E D7
        lda #$80                   ; D797 A9 80   
        sta $13                    ; D799 85 13   
        pla                        ; D79B 68      
        bne LD76E                  ; D79C D0 D0    ; laco (volta)
GARBAG:
        ldx MEMSIZ                 ; D79E A6 73   
        lda $74                    ; D7A0 A5 74   
LD7A2:
        stx FRETOP                 ; D7A2 86 6F   
        sta $70                    ; D7A4 85 70   
        ldy #$00                   ; D7A6 A0 00   
        sty $8B                    ; D7A8 84 8B   
        lda STREND                 ; D7AA A5 6D   
        ldx $6E                    ; D7AC A6 6E   
        sta $9B                    ; D7AE 85 9B   
        stx $9C                    ; D7B0 86 9C   
        lda #$55                   ; D7B2 A9 55    ; "U"
        ldx #$00                   ; D7B4 A2 00   
        sta $5E                    ; D7B6 85 5E   
        stx $5F                    ; D7B8 86 5F   
LD7BA:
        cmp $52                    ; D7BA C5 52   
        beq LD7C3                  ; D7BC F0 05   
        jsr LD83D                  ; D7BE 20 3D D8
        beq LD7BA                  ; D7C1 F0 F7    ; laco (volta)
LD7C3:
        lda #$07                   ; D7C3 A9 07   
        sta $8F                    ; D7C5 85 8F   
        lda VARTAB                 ; D7C7 A5 69   
        ldx $6A                    ; D7C9 A6 6A   
        sta $5E                    ; D7CB 85 5E   
        stx $5F                    ; D7CD 86 5F   
LD7CF:
        cpx $6C                    ; D7CF E4 6C   
        bne LD7D7                  ; D7D1 D0 04   
        cmp ARYTAB                 ; D7D3 C5 6B   
        beq LD7DC                  ; D7D5 F0 05   
LD7D7:
        jsr LD833                  ; D7D7 20 33 D8
        beq LD7CF                  ; D7DA F0 F3    ; laco (volta)
LD7DC:
        sta $94                    ; D7DC 85 94   
        stx $95                    ; D7DE 86 95   
        lda #$03                   ; D7E0 A9 03   
        sta $8F                    ; D7E2 85 8F   
LD7E4:
        lda $94                    ; D7E4 A5 94   
        ldx $95                    ; D7E6 A6 95   
LD7E8:
        cpx $6E                    ; D7E8 E4 6E   
        bne LD7F3                  ; D7EA D0 07   
        cmp STREND                 ; D7EC C5 6D   
        bne LD7F3                  ; D7EE D0 03   
        jmp LD87C                  ; D7F0 4C 7C D8
LD7F3:
        sta $5E                    ; D7F3 85 5E   
        stx $5F                    ; D7F5 86 5F   
        ldy #$00                   ; D7F7 A0 00   
        lda ($5E),y                ; D7F9 B1 5E   
        tax                        ; D7FB AA      
        iny                        ; D7FC C8      
        lda ($5E),y                ; D7FD B1 5E   
        php                        ; D7FF 08      
        iny                        ; D800 C8      
        lda ($5E),y                ; D801 B1 5E   
        adc $94                    ; D803 65 94   
        sta $94                    ; D805 85 94   
        iny                        ; D807 C8      
        lda ($5E),y                ; D808 B1 5E   
        adc $95                    ; D80A 65 95   
        sta $95                    ; D80C 85 95   
        plp                        ; D80E 28      
        bpl LD7E4                  ; D80F 10 D3    ; laco (volta)
        txa                        ; D811 8A      
        bmi LD7E4                  ; D812 30 D0    ; laco (volta)
        iny                        ; D814 C8      
        lda ($5E),y                ; D815 B1 5E   
        ldy #$00                   ; D817 A0 00   
        asl a                      ; D819 0A      
        adc #$05                   ; D81A 69 05   
        adc $5E                    ; D81C 65 5E   
        sta $5E                    ; D81E 85 5E   
        bcc LD824                  ; D820 90 02   
        inc $5F                    ; D822 E6 5F   
LD824:
        ldx $5F                    ; D824 A6 5F   
LD826:
        cpx $95                    ; D826 E4 95   
        bne LD82E                  ; D828 D0 04   
        cmp $94                    ; D82A C5 94   
        beq LD7E8                  ; D82C F0 BA    ; laco (volta)
LD82E:
        jsr LD83D                  ; D82E 20 3D D8
        beq LD826                  ; D831 F0 F3    ; laco (volta)
LD833:
        lda ($5E),y                ; D833 B1 5E   
        bmi LD86C                  ; D835 30 35   
        iny                        ; D837 C8      
        lda ($5E),y                ; D838 B1 5E   
        bpl LD86C                  ; D83A 10 30   
        iny                        ; D83C C8      
LD83D:
        lda ($5E),y                ; D83D B1 5E   
        beq LD86C                  ; D83F F0 2B   
        iny                        ; D841 C8      
        lda ($5E),y                ; D842 B1 5E   
        tax                        ; D844 AA      
        iny                        ; D845 C8      
        lda ($5E),y                ; D846 B1 5E   
        cmp $70                    ; D848 C5 70   
        bcc LD852                  ; D84A 90 06   
        bne LD86C                  ; D84C D0 1E   
        cpx FRETOP                 ; D84E E4 6F   
        bcs LD86C                  ; D850 B0 1A   
LD852:
        cmp $9C                    ; D852 C5 9C   
        bcc LD86C                  ; D854 90 16   
        bne LD85C                  ; D856 D0 04   
        cpx $9B                    ; D858 E4 9B   
        bcc LD86C                  ; D85A 90 10   
LD85C:
        stx $9B                    ; D85C 86 9B   
        sta $9C                    ; D85E 85 9C   
        lda $5E                    ; D860 A5 5E   
        ldx $5F                    ; D862 A6 5F   
        sta $8A                    ; D864 85 8A   
        stx $8B                    ; D866 86 8B   
        lda $8F                    ; D868 A5 8F   
        sta $91                    ; D86A 85 91   
LD86C:
        lda $8F                    ; D86C A5 8F   
        clc                        ; D86E 18      
        adc $5E                    ; D86F 65 5E   
        sta $5E                    ; D871 85 5E   
        bcc LD877                  ; D873 90 02   
        inc $5F                    ; D875 E6 5F   
LD877:
        ldx $5F                    ; D877 A6 5F   
        ldy #$00                   ; D879 A0 00   
        rts                        ; D87B 60      
LD87C:
        ldx $8B                    ; D87C A6 8B   
        beq LD877                  ; D87E F0 F7    ; laco (volta)
        lda $91                    ; D880 A5 91   
        and #$04                   ; D882 29 04   
        lsr a                      ; D884 4A      
        tay                        ; D885 A8      
        sta $91                    ; D886 85 91   
        lda ($8A),y                ; D888 B1 8A   
        adc $9B                    ; D88A 65 9B   
        sta $96                    ; D88C 85 96   
        lda $9C                    ; D88E A5 9C   
        adc #$00                   ; D890 69 00   
        sta $97                    ; D892 85 97   
        lda FRETOP                 ; D894 A5 6F   
        ldx $70                    ; D896 A6 70   
        sta $94                    ; D898 85 94   
        stx $95                    ; D89A 86 95   
        jsr LC689                  ; D89C 20 89 C6
        ldy $91                    ; D89F A4 91   
        iny                        ; D8A1 C8      
        lda $94                    ; D8A2 A5 94   
        sta ($8A),y                ; D8A4 91 8A   
        tax                        ; D8A6 AA      
        inc $95                    ; D8A7 E6 95   
        lda $95                    ; D8A9 A5 95   
        iny                        ; D8AB C8      
        sta ($8A),y                ; D8AC 91 8A   
        jmp LD7A2                  ; D8AE 4C A2 D7
CONCAT:
        lda $A1                    ; D8B1 A5 A1   
        pha                        ; D8B3 48      
        lda $A0                    ; D8B4 A5 A0   
        pha                        ; D8B6 48      
        jsr LD188                  ; D8B7 20 88 D1
        jsr CHKSTR                 ; D8BA 20 94 D0
        pla                        ; D8BD 68      
        sta $AB                    ; D8BE 85 AB   
        pla                        ; D8C0 68      
        sta $AC                    ; D8C1 85 AC   
        ldy #$00                   ; D8C3 A0 00   
        lda ($AB),y                ; D8C5 B1 AB   
        clc                        ; D8C7 18      
        adc ($A0),y                ; D8C8 71 A0   
        bcc LD8D1                  ; D8CA 90 05   
        ldx #$B0                   ; D8CC A2 B0    ; "0" (c/ bit 7)
        jmp ERROR                  ; D8CE 4C 01 C7
LD8D1:
        jsr STRINI                 ; D8D1 20 EF D6
        jsr MOVINS                 ; D8D4 20 EE D8
        lda $8C                    ; D8D7 A5 8C   
        ldy $8D                    ; D8D9 A4 8D   
        jsr FRETMP                 ; D8DB 20 1E D9
        jsr LD900                  ; D8DE 20 00 D9
        lda $AB                    ; D8E1 A5 AB   
        ldy $AC                    ; D8E3 A4 AC   
        jsr FRETMP                 ; D8E5 20 1E D9
        jsr LD744                  ; D8E8 20 44 D7
        jmp LD0BD                  ; D8EB 4C BD D0
MOVINS:
        ldy #$00                   ; D8EE A0 00   
        lda ($AB),y                ; D8F0 B1 AB   
        pha                        ; D8F2 48      
        iny                        ; D8F3 C8      
        lda ($AB),y                ; D8F4 B1 AB   
        tax                        ; D8F6 AA      
        iny                        ; D8F7 C8      
        lda ($AB),y                ; D8F8 B1 AB   
        tay                        ; D8FA A8      
        pla                        ; D8FB 68      
MOVSTR:
        stx $5E                    ; D8FC 86 5E   
        sty $5F                    ; D8FE 84 5F   
LD900:
        tay                        ; D900 A8      
        beq LD90D                  ; D901 F0 0A   
        pha                        ; D903 48      
LD904:
        dey                        ; D904 88      
        lda ($5E),y                ; D905 B1 5E   
        sta ($71),y                ; D907 91 71   
        tya                        ; D909 98      
        bne LD904                  ; D90A D0 F8    ; laco (volta)
        pla                        ; D90C 68      
LD90D:
        clc                        ; D90D 18      
        adc $71                    ; D90E 65 71   
        sta $71                    ; D910 85 71   
        bcc LD916                  ; D912 90 02   
        inc $72                    ; D914 E6 72   
LD916:
        rts                        ; D916 60      
LD917:
        jsr CHKSTR                 ; D917 20 94 D0
LD91A:
        lda $A0                    ; D91A A5 A0   
        ldy $A1                    ; D91C A4 A1   
FRETMP:
        sta $5E                    ; D91E 85 5E   
        sty $5F                    ; D920 84 5F   
        jsr FRETMS                 ; D922 20 4F D9
        php                        ; D925 08      
        ldy #$00                   ; D926 A0 00   
        lda ($5E),y                ; D928 B1 5E   
        pha                        ; D92A 48      
        iny                        ; D92B C8      
        lda ($5E),y                ; D92C B1 5E   
        tax                        ; D92E AA      
        iny                        ; D92F C8      
        lda ($5E),y                ; D930 B1 5E   
        tay                        ; D932 A8      
        pla                        ; D933 68      
        plp                        ; D934 28      
        bne LD94A                  ; D935 D0 13   
        cpy $70                    ; D937 C4 70   
        bne LD94A                  ; D939 D0 0F   
        cpx FRETOP                 ; D93B E4 6F   
        bne LD94A                  ; D93D D0 0B   
        pha                        ; D93F 48      
        clc                        ; D940 18      
        adc FRETOP                 ; D941 65 6F   
        sta FRETOP                 ; D943 85 6F   
        bcc LD949                  ; D945 90 02   
        inc $70                    ; D947 E6 70   
LD949:
        pla                        ; D949 68      
LD94A:
        stx $5E                    ; D94A 86 5E   
        sty $5F                    ; D94C 84 5F   
        rts                        ; D94E 60      
FRETMS:
        cpy $54                    ; D94F C4 54   
        bne LD95F                  ; D951 D0 0C   
        cmp $53                    ; D953 C5 53   
        bne LD95F                  ; D955 D0 08   
        sta $52                    ; D957 85 52   
        sbc #$03                   ; D959 E9 03   
        sta $53                    ; D95B 85 53   
        ldy #$00                   ; D95D A0 00   
LD95F:
        rts                        ; D95F 60      
        jsr CONINT                 ; D960 20 15 DA
        txa                        ; D963 8A      
        pha                        ; D964 48      
        lda #$01                   ; D965 A9 01   
        jsr LD6F7                  ; D967 20 F7 D6
        pla                        ; D96A 68      
        ldy #$00                   ; D96B A0 00   
        sta ($9E),y                ; D96D 91 9E   
        pla                        ; D96F 68      
        pla                        ; D970 68      
        jmp LD744                  ; D971 4C 44 D7
        jsr LD9D3                  ; D974 20 D3 D9
        cmp ($8C),y                ; D977 D1 8C   
        tya                        ; D979 98      
LD97A:
        bcc LD980                  ; D97A 90 04   
        lda ($8C),y                ; D97C B1 8C   
        tax                        ; D97E AA      
        tya                        ; D97F 98      
LD980:
        pha                        ; D980 48      
LD981:
        txa                        ; D981 8A      
LD982:
        pha                        ; D982 48      
        jsr LD6F7                  ; D983 20 F7 D6
        lda $8C                    ; D986 A5 8C   
        ldy $8D                    ; D988 A4 8D   
        jsr FRETMP                 ; D98A 20 1E D9
        pla                        ; D98D 68      
        tay                        ; D98E A8      
        pla                        ; D98F 68      
        clc                        ; D990 18      
        adc $5E                    ; D991 65 5E   
        sta $5E                    ; D993 85 5E   
        bcc LD999                  ; D995 90 02   
        inc $5F                    ; D997 E6 5F   
LD999:
        tya                        ; D999 98      
        jsr LD900                  ; D99A 20 00 D9
        jmp LD744                  ; D99D 4C 44 D7
        jsr LD9D3                  ; D9A0 20 D3 D9
        clc                        ; D9A3 18      
        sbc ($8C),y                ; D9A4 F1 8C   
        eor #$FF                   ; D9A6 49 FF   
        jmp LD97A                  ; D9A8 4C 7A D9
        lda #$FF                   ; D9AB A9 FF   
        sta $A1                    ; D9AD 85 A1   
        jsr CHRGOT                 ; D9AF 20 B7 00
        cmp #$29                   ; D9B2 C9 29    ; ")"
        beq LD9BC                  ; D9B4 F0 06   
        jsr LD1E6                  ; D9B6 20 E6 D1
        jsr GTBYT                  ; D9B9 20 12 DA
LD9BC:
        jsr LD9D3                  ; D9BC 20 D3 D9
        dex                        ; D9BF CA      
        txa                        ; D9C0 8A      
        pha                        ; D9C1 48      
        clc                        ; D9C2 18      
        ldx #$00                   ; D9C3 A2 00   
        sbc ($8C),y                ; D9C5 F1 8C   
        bcs LD981                  ; D9C7 B0 B8    ; laco (volta)
        eor #$FF                   ; D9C9 49 FF   
        cmp $A1                    ; D9CB C5 A1   
        bcc LD982                  ; D9CD 90 B3    ; laco (volta)
        lda $A1                    ; D9CF A5 A1   
        bcs LD982                  ; D9D1 B0 AF    ; laco (volta)
LD9D3:
        jsr CHKCLS                 ; D9D3 20 E0 D1
        pla                        ; D9D6 68      
        tay                        ; D9D7 A8      
        pla                        ; D9D8 68      
        sta $91                    ; D9D9 85 91   
        pla                        ; D9DB 68      
        pla                        ; D9DC 68      
        pla                        ; D9DD 68      
        tax                        ; D9DE AA      
        pla                        ; D9DF 68      
        sta $8C                    ; D9E0 85 8C   
        pla                        ; D9E2 68      
        sta $8D                    ; D9E3 85 8D   
        lda $91                    ; D9E5 A5 91   
        pha                        ; D9E7 48      
        tya                        ; D9E8 98      
        pha                        ; D9E9 48      
        ldy #$00                   ; D9EA A0 00   
        txa                        ; D9EC 8A      
        beq LDA0C                  ; D9ED F0 1D   
        rts                        ; D9EF 60      
        jsr LD9F6                  ; D9F0 20 F6 D9
        jmp SNGFLT                 ; D9F3 4C 1B D6
LD9F6:
        jsr LD917                  ; D9F6 20 17 D9
        ldx #$00                   ; D9F9 A2 00   
        stx $11                    ; D9FB 86 11   
        tay                        ; D9FD A8      
        rts                        ; D9FE 60      
        jsr LD9F6                  ; D9FF 20 F6 D9
        beq LDA0C                  ; DA02 F0 08   
        ldy #$00                   ; DA04 A0 00   
        lda ($5E),y                ; DA06 B1 5E   
        tay                        ; DA08 A8      
        jmp SNGFLT                 ; DA09 4C 1B D6
LDA0C:
        jmp LD4B3                  ; DA0C 4C B3 D4
LDA0F:
        jsr CHRGET                 ; DA0F 20 B1 00
GTBYT:
        jsr FRMNUM                 ; DA12 20 8F D0
CONINT:
        jsr LD422                  ; DA15 20 22 D4
        ldx $A0                    ; DA18 A6 A0   
        bne LDA0C                  ; DA1A D0 F0    ; laco (volta)
        ldx $A1                    ; DA1C A6 A1   
        jmp CHRGOT                 ; DA1E 4C B7 00
        jsr LD9F6                  ; DA21 20 F6 D9
        bne LDA29                  ; DA24 D0 03   
        jmp LDB68                  ; DA26 4C 68 DB
LDA29:
        ldx $B8                    ; DA29 A6 B8   
        ldy $B9                    ; DA2B A4 B9   
        stx $AD                    ; DA2D 86 AD   
        sty $AE                    ; DA2F 84 AE   
        ldx $5E                    ; DA31 A6 5E   
        stx $B8                    ; DA33 86 B8   
        clc                        ; DA35 18      
        adc $5E                    ; DA36 65 5E   
        sta $60                    ; DA38 85 60   
        ldx $5F                    ; DA3A A6 5F   
        stx $B9                    ; DA3C 86 B9   
        bcc LDA41                  ; DA3E 90 01   
        inx                        ; DA40 E8      
LDA41:
        stx $61                    ; DA41 86 61   
        ldy #$00                   ; DA43 A0 00   
        lda ($60),y                ; DA45 B1 60   
        pha                        ; DA47 48      
        lda #$00                   ; DA48 A9 00   
        sta ($60),y                ; DA4A 91 60   
        jsr CHRGOT                 ; DA4C 20 B7 00
        jsr FIN                    ; DA4F 20 64 DF
        pla                        ; DA52 68      
        ldy #$00                   ; DA53 A0 00   
        sta ($60),y                ; DA55 91 60   
LDA57:
        ldx $AD                    ; DA57 A6 AD   
        ldy $AE                    ; DA59 A4 AE   
        stx $B8                    ; DA5B 86 B8   
        sty $B9                    ; DA5D 84 B9   
        rts                        ; DA5F 60      
LDA60:
        jsr FRMNUM                 ; DA60 20 8F D0
        jsr GETADR                 ; DA63 20 6C DA
COMBYTE:
        jsr LD1E6                  ; DA66 20 E6 D1
        jmp GTBYT                  ; DA69 4C 12 DA
GETADR:
        lda $9D                    ; DA6C A5 9D   
        cmp #$91                   ; DA6E C9 91   
        bcs LDA0C                  ; DA70 B0 9A    ; laco (volta)
        jsr QINT                   ; DA72 20 0C DF
        lda $A0                    ; DA75 A5 A0   
        ldy $A1                    ; DA77 A4 A1   
        sty $50                    ; DA79 84 50   
        sta $51                    ; DA7B 85 51   
        rts                        ; DA7D 60      
        lda $50                    ; DA7E A5 50   
        pha                        ; DA80 48      
        lda $51                    ; DA81 A5 51   
        pha                        ; DA83 48      
        jsr GETADR                 ; DA84 20 6C DA
        ldy #$00                   ; DA87 A0 00   
        lda ($50),y                ; DA89 B1 50   
        tay                        ; DA8B A8      
        pla                        ; DA8C 68      
        sta $51                    ; DA8D 85 51   
        pla                        ; DA8F 68      
        sta $50                    ; DA90 85 50   
        jmp SNGFLT                 ; DA92 4C 1B D6
        jsr LDA60                  ; DA95 20 60 DA
        txa                        ; DA98 8A      
        ldy #$00                   ; DA99 A0 00   
        sta ($50),y                ; DA9B 91 50   
        rts                        ; DA9D 60      
        jsr LDA60                  ; DA9E 20 60 DA
        stx $85                    ; DAA1 86 85   
        ldx #$00                   ; DAA3 A2 00   
        jsr CHRGOT                 ; DAA5 20 B7 00
        beq LDAAD                  ; DAA8 F0 03   
        jsr COMBYTE                ; DAAA 20 66 DA
LDAAD:
        stx $86                    ; DAAD 86 86   
        ldy #$00                   ; DAAF A0 00   
LDAB1:
        lda ($50),y                ; DAB1 B1 50   
        eor $86                    ; DAB3 45 86   
        and $85                    ; DAB5 25 85   
        beq LDAB1                  ; DAB7 F0 F8    ; laco (volta)
LDAB9:
        rts                        ; DAB9 60      
FADDH:
        lda #$7E                   ; DABA A9 7E    ; "~"
        ldy #$E1                   ; DABC A0 E1    ; "a" (c/ bit 7)
        jmp FADD                   ; DABE 4C D8 DA
FSUB:
        jsr CONUPK                 ; DAC1 20 FD DC
FSUBT:
        lda $A2                    ; DAC4 A5 A2   
        eor #$FF                   ; DAC6 49 FF   
        sta $A2                    ; DAC8 85 A2   
        eor $AA                    ; DACA 45 AA   
        sta $AB                    ; DACC 85 AB   
        lda $9D                    ; DACE A5 9D   
        jmp FADDT                  ; DAD0 4C DB DA
LDAD3:
        jsr LDC0A                  ; DAD3 20 0A DC
        bcc LDB14                  ; DAD6 90 3C   
FADD:
        jsr CONUPK                 ; DAD8 20 FD DC
FADDT:
        bne LDAE0                  ; DADB D0 03   
        jmp MOVFA                  ; DADD 4C 6D DE
LDAE0:
        ldx $AC                    ; DAE0 A6 AC   
        stx $92                    ; DAE2 86 92   
        ldx #$A5                   ; DAE4 A2 A5    ; "%" (c/ bit 7)
CHKCOM:
        lda $A5                    ; DAE6 A5 A5   
SYNCHR:
        tay                        ; DAE8 A8      
        beq LDAB9                  ; DAE9 F0 CE    ; laco (volta)
        sec                        ; DAEB 38      
        sbc $9D                    ; DAEC E5 9D   
        beq LDB14                  ; DAEE F0 24   
        bcc LDB04                  ; DAF0 90 12   
        sty $9D                    ; DAF2 84 9D   
        ldy $AA                    ; DAF4 A4 AA   
        sty $A2                    ; DAF6 84 A2   
        eor #$FF                   ; DAF8 49 FF   
        adc #$00                   ; DAFA 69 00   
        ldy #$00                   ; DAFC A0 00   
        sty $92                    ; DAFE 84 92   
        ldx #$9D                   ; DB00 A2 9D   
        bne LDB08                  ; DB02 D0 04   
LDB04:
        ldy #$00                   ; DB04 A0 00   
        sty $AC                    ; DB06 84 AC   
LDB08:
        cmp #$F9                   ; DB08 C9 F9    ; "y" (c/ bit 7)
        bmi LDAD3                  ; DB0A 30 C7    ; laco (volta)
        tay                        ; DB0C A8      
        lda $AC                    ; DB0D A5 AC   
        lsr $01,x                  ; DB0F 56 01   
        jsr LDC21                  ; DB11 20 21 DC
LDB14:
        bit $AB                    ; DB14 24 AB   
        bpl LDB6F                  ; DB16 10 57   
        ldy #$9D                   ; DB18 A0 9D   
        cpx #$A5                   ; DB1A E0 A5    ; "%" (c/ bit 7)
        beq LDB20                  ; DB1C F0 02   
        ldy #$A5                   ; DB1E A0 A5    ; "%" (c/ bit 7)
LDB20:
        sec                        ; DB20 38      
        eor #$FF                   ; DB21 49 FF   
        adc $92                    ; DB23 65 92   
        sta $AC                    ; DB25 85 AC   
        lda a:$0004,y              ; DB27 B9 04 00
        sbc $04,x                  ; DB2A F5 04   
        sta $A1                    ; DB2C 85 A1   
        lda a:$0003,y              ; DB2E B9 03 00
        sbc $03,x                  ; DB31 F5 03   
        sta $A0                    ; DB33 85 A0   
        lda a:$0002,y              ; DB35 B9 02 00
        sbc $02,x                  ; DB38 F5 02   
        sta $9F                    ; DB3A 85 9F   
        lda a:$0001,y              ; DB3C B9 01 00
        sbc $01,x                  ; DB3F F5 01   
        sta $9E                    ; DB41 85 9E   
LDB43:
        bcs LDB48                  ; DB43 B0 03   
        jsr LDBB8                  ; DB45 20 B8 DB
LDB48:
        ldy #$00                   ; DB48 A0 00   
        tya                        ; DB4A 98      
        clc                        ; DB4B 18      
LDB4C:
        ldx $9E                    ; DB4C A6 9E   
        bne LDB9A                  ; DB4E D0 4A   
        ldx $9F                    ; DB50 A6 9F   
        stx $9E                    ; DB52 86 9E   
        ldx $A0                    ; DB54 A6 A0   
        stx $9F                    ; DB56 86 9F   
        ldx $A1                    ; DB58 A6 A1   
        stx $A0                    ; DB5A 86 A0   
        ldx $AC                    ; DB5C A6 AC   
        stx $A1                    ; DB5E 86 A1   
        sty $AC                    ; DB60 84 AC   
        adc #$08                   ; DB62 69 08   
        cmp #$20                   ; DB64 C9 20    ; " "
        bne LDB4C                  ; DB66 D0 E4    ; laco (volta)
LDB68:
        lda #$00                   ; DB68 A9 00   
LDB6A:
        sta $9D                    ; DB6A 85 9D   
LDB6C:
        sta $A2                    ; DB6C 85 A2   
        rts                        ; DB6E 60      
LDB6F:
        adc $92                    ; DB6F 65 92   
        sta $AC                    ; DB71 85 AC   
        lda $A1                    ; DB73 A5 A1   
        adc $A9                    ; DB75 65 A9   
        sta $A1                    ; DB77 85 A1   
        lda $A0                    ; DB79 A5 A0   
        adc $A8                    ; DB7B 65 A8   
        sta $A0                    ; DB7D 85 A0   
        lda $9F                    ; DB7F A5 9F   
        adc $A7                    ; DB81 65 A7   
        sta $9F                    ; DB83 85 9F   
        lda $9E                    ; DB85 A5 9E   
        adc $A6                    ; DB87 65 A6   
        sta $9E                    ; DB89 85 9E   
        jmp LDBA7                  ; DB8B 4C A7 DB
LDB8E:
        adc #$01                   ; DB8E 69 01   
        asl $AC                    ; DB90 06 AC   
        rol $A1                    ; DB92 26 A1   
        rol $A0                    ; DB94 26 A0   
        rol $9F                    ; DB96 26 9F   
        rol $9E                    ; DB98 26 9E   
LDB9A:
        bpl LDB8E                  ; DB9A 10 F2    ; laco (volta)
        sec                        ; DB9C 38      
        sbc $9D                    ; DB9D E5 9D   
        bcs LDB68                  ; DB9F B0 C7    ; laco (volta)
        eor #$FF                   ; DBA1 49 FF   
        adc #$01                   ; DBA3 69 01   
        sta $9D                    ; DBA5 85 9D   
LDBA7:
        bcc LDBB7                  ; DBA7 90 0E   
LDBA9:
        inc $9D                    ; DBA9 E6 9D   
        beq LDBEF                  ; DBAB F0 42   
        ror $9E                    ; DBAD 66 9E   
        ror $9F                    ; DBAF 66 9F   
        ror $A0                    ; DBB1 66 A0   
        ror $A1                    ; DBB3 66 A1   
        ror $AC                    ; DBB5 66 AC   
LDBB7:
        rts                        ; DBB7 60      
LDBB8:
        lda $A2                    ; DBB8 A5 A2   
        eor #$FF                   ; DBBA 49 FF   
        sta $A2                    ; DBBC 85 A2   
LDBBE:
        lda $9E                    ; DBBE A5 9E   
        eor #$FF                   ; DBC0 49 FF   
        sta $9E                    ; DBC2 85 9E   
        lda $9F                    ; DBC4 A5 9F   
        eor #$FF                   ; DBC6 49 FF   
        sta $9F                    ; DBC8 85 9F   
        lda $A0                    ; DBCA A5 A0   
        eor #$FF                   ; DBCC 49 FF   
        sta $A0                    ; DBCE 85 A0   
        lda $A1                    ; DBD0 A5 A1   
        eor #$FF                   ; DBD2 49 FF   
        sta $A1                    ; DBD4 85 A1   
        lda $AC                    ; DBD6 A5 AC   
        eor #$FF                   ; DBD8 49 FF   
        sta $AC                    ; DBDA 85 AC   
        inc $AC                    ; DBDC E6 AC   
        bne LDBEE                  ; DBDE D0 0E   
LDBE0:
        inc $A1                    ; DBE0 E6 A1   
        bne LDBEE                  ; DBE2 D0 0A   
        inc $A0                    ; DBE4 E6 A0   
        bne LDBEE                  ; DBE6 D0 06   
        inc $9F                    ; DBE8 E6 9F   
        bne LDBEE                  ; DBEA D0 02   
        inc $9E                    ; DBEC E6 9E   
LDBEE:
        rts                        ; DBEE 60      
LDBEF:
        ldx #$40                   ; DBEF A2 40    ; "@"
        jmp ERROR                  ; DBF1 4C 01 C7
LDBF4:
        ldx #$61                   ; DBF4 A2 61    ; "a"
LDBF6:
        ldy $04,x                  ; DBF6 B4 04   
        sty $AC                    ; DBF8 84 AC   
        ldy $03,x                  ; DBFA B4 03   
        sty $04,x                  ; DBFC 94 04   
        ldy $02,x                  ; DBFE B4 02   
        sty $03,x                  ; DC00 94 03   
        ldy $01,x                  ; DC02 B4 01   
        sty $02,x                  ; DC04 94 02   
        ldy $A4                    ; DC06 A4 A4   
        sty $01,x                  ; DC08 94 01   
LDC0A:
        adc #$08                   ; DC0A 69 08   
        bmi LDBF6                  ; DC0C 30 E8    ; laco (volta)
        beq LDBF6                  ; DC0E F0 E6    ; laco (volta)
        sbc #$08                   ; DC10 E9 08   
        tay                        ; DC12 A8      
        lda $AC                    ; DC13 A5 AC   
        bcs LDC2B                  ; DC15 B0 14   
LDC17:
        asl $01,x                  ; DC17 16 01   
        bcc LDC1D                  ; DC19 90 02   
        inc $01,x                  ; DC1B F6 01   
LDC1D:
        ror $01,x                  ; DC1D 76 01   
        ror $01,x                  ; DC1F 76 01   
LDC21:
        ror $02,x                  ; DC21 76 02   
        ror $03,x                  ; DC23 76 03   
        ror $04,x                  ; DC25 76 04   
        ror a                      ; DC27 6A      
        iny                        ; DC28 C8      
        bne LDC17                  ; DC29 D0 EC    ; laco (volta)
LDC2B:
        clc                        ; DC2B 18      
        rts                        ; DC2C 60      
        .byte $81,$00,$00,$00,$00,$03,$7F,$5E         ; DC2D |.......^|
        .byte $56,$CB,$79,$80,$13,$9B,$0B,$64         ; DC35 |VKy....d|
        .byte $80,$76,$38,$93,$16,$82,$38,$AA         ; DC3D |.v8...8*|
        .byte $3B,$20,$80,$35,$04,$F3,$34,$81         ; DC45 |; .5.s4.|
        .byte $35,$04,$F3,$34,$80,$80,$00,$00         ; DC4D |5.s4....|
        .byte $00,$80,$31,$72,$17                     ; DC55 |..1r.|
        sed                        ; DC5A F8      
LOG:
        jsr SIGN                   ; DC5B 20 9C DE
        beq LDC62                  ; DC5E F0 02   
        bpl LDC65                  ; DC60 10 03   
LDC62:
        jmp LD4B3                  ; DC62 4C B3 D4
LDC65:
        lda $9D                    ; DC65 A5 9D   
        sbc #$7F                   ; DC67 E9 7F   
        pha                        ; DC69 48      
        lda #$80                   ; DC6A A9 80   
        sta $9D                    ; DC6C 85 9D   
        lda #$47                   ; DC6E A9 47    ; "G"
        ldy #$DC                   ; DC70 A0 DC    ; "\" (c/ bit 7)
        jsr FADD                   ; DC72 20 D8 DA
        lda #$4C                   ; DC75 A9 4C    ; "L"
        ldy #$DC                   ; DC77 A0 DC    ; "\" (c/ bit 7)
        jsr FDIV                   ; DC79 20 80 DD
        lda #$2D                   ; DC7C A9 2D    ; "-"
        ldy #$DC                   ; DC7E A0 DC    ; "\" (c/ bit 7)
        jsr FSUB                   ; DC80 20 C1 DA
        lda #$32                   ; DC83 A9 32    ; "2"
        ldy #$DC                   ; DC85 A0 DC    ; "\" (c/ bit 7)
        jsr LE276                  ; DC87 20 76 E2
        lda #$51                   ; DC8A A9 51    ; "Q"
        ldy #$DC                   ; DC8C A0 DC    ; "\" (c/ bit 7)
        jsr FADD                   ; DC8E 20 D8 DA
        pla                        ; DC91 68      
        jsr LDFEF                  ; DC92 20 EF DF
        lda #$56                   ; DC95 A9 56    ; "V"
        ldy #$DC                   ; DC97 A0 DC    ; "\" (c/ bit 7)
FMULT:
        jsr CONUPK                 ; DC99 20 FD DC
FMULTT:
        bne LDCA1                  ; DC9C D0 03   
        jmp LDCFC                  ; DC9E 4C FC DC
LDCA1:
        jsr LDD28                  ; DCA1 20 28 DD
        lda #$00                   ; DCA4 A9 00   
        sta $62                    ; DCA6 85 62   
        sta $63                    ; DCA8 85 63   
        sta $64                    ; DCAA 85 64   
        sta $65                    ; DCAC 85 65   
        lda $AC                    ; DCAE A5 AC   
        jsr LDCCA                  ; DCB0 20 CA DC
        lda $A1                    ; DCB3 A5 A1   
        jsr LDCCA                  ; DCB5 20 CA DC
        lda $A0                    ; DCB8 A5 A0   
        jsr LDCCA                  ; DCBA 20 CA DC
        lda $9F                    ; DCBD A5 9F   
        jsr LDCCA                  ; DCBF 20 CA DC
        lda $9E                    ; DCC2 A5 9E   
        jsr LDCCF                  ; DCC4 20 CF DC
        jmp LDE00                  ; DCC7 4C 00 DE
LDCCA:
        bne LDCCF                  ; DCCA D0 03   
        jmp LDBF4                  ; DCCC 4C F4 DB
LDCCF:
        lsr a                      ; DCCF 4A      
        ora #$80                   ; DCD0 09 80   
LDCD2:
        tay                        ; DCD2 A8      
        bcc LDCEE                  ; DCD3 90 19   
        clc                        ; DCD5 18      
        lda $65                    ; DCD6 A5 65   
        adc $A9                    ; DCD8 65 A9   
        sta $65                    ; DCDA 85 65   
        lda $64                    ; DCDC A5 64   
        adc $A8                    ; DCDE 65 A8   
        sta $64                    ; DCE0 85 64   
        lda $63                    ; DCE2 A5 63   
        adc $A7                    ; DCE4 65 A7   
        sta $63                    ; DCE6 85 63   
        lda $62                    ; DCE8 A5 62   
        adc $A6                    ; DCEA 65 A6   
        sta $62                    ; DCEC 85 62   
LDCEE:
        ror $62                    ; DCEE 66 62   
        ror $63                    ; DCF0 66 63   
        ror $64                    ; DCF2 66 64   
        ror $65                    ; DCF4 66 65   
        ror $AC                    ; DCF6 66 AC   
        tya                        ; DCF8 98      
        lsr a                      ; DCF9 4A      
        bne LDCD2                  ; DCFA D0 D6    ; laco (volta)
LDCFC:
        rts                        ; DCFC 60      
CONUPK:
        sta $5E                    ; DCFD 85 5E   
        sty $5F                    ; DCFF 84 5F   
        ldy #$04                   ; DD01 A0 04   
        lda ($5E),y                ; DD03 B1 5E   
        sta $A9                    ; DD05 85 A9   
        dey                        ; DD07 88      
        lda ($5E),y                ; DD08 B1 5E   
        sta $A8                    ; DD0A 85 A8   
        dey                        ; DD0C 88      
        lda ($5E),y                ; DD0D B1 5E   
        sta $A7                    ; DD0F 85 A7   
        dey                        ; DD11 88      
        lda ($5E),y                ; DD12 B1 5E   
        sta $AA                    ; DD14 85 AA   
        eor $A2                    ; DD16 45 A2   
        sta $AB                    ; DD18 85 AB   
        lda $AA                    ; DD1A A5 AA   
        ora #$80                   ; DD1C 09 80   
        sta $A6                    ; DD1E 85 A6   
        dey                        ; DD20 88      
        lda ($5E),y                ; DD21 B1 5E   
        sta $A5                    ; DD23 85 A5   
        lda $9D                    ; DD25 A5 9D   
        rts                        ; DD27 60      
LDD28:
        lda $A5                    ; DD28 A5 A5   
LDD2A:
        beq LDD4B                  ; DD2A F0 1F   
        clc                        ; DD2C 18      
        adc $9D                    ; DD2D 65 9D   
        bcc LDD35                  ; DD2F 90 04   
        bmi LDD50                  ; DD31 30 1D   
        clc                        ; DD33 18      
LDD34:
        bit $1410                  ; DD34 2C 10 14
        adc #$80                   ; DD37 69 80   
        sta $9D                    ; DD39 85 9D   
        bne LDD40                  ; DD3B D0 03   
        jmp LDB6C                  ; DD3D 4C 6C DB
LDD40:
        lda $AB                    ; DD40 A5 AB   
        sta $A2                    ; DD42 85 A2   
        rts                        ; DD44 60      
LDD45:
        lda $A2                    ; DD45 A5 A2   
        eor #$FF                   ; DD47 49 FF   
        bmi LDD50                  ; DD49 30 05   
LDD4B:
        pla                        ; DD4B 68      
        pla                        ; DD4C 68      
        jmp LDB68                  ; DD4D 4C 68 DB
LDD50:
        jmp LDBEF                  ; DD50 4C EF DB
MUL10:
        jsr MOVAF                  ; DD53 20 7D DE
        tax                        ; DD56 AA      
        beq LDD69                  ; DD57 F0 10   
        clc                        ; DD59 18      
        adc #$02                   ; DD5A 69 02   
        bcs LDD50                  ; DD5C B0 F2    ; laco (volta)
        ldx #$00                   ; DD5E A2 00   
        stx $AB                    ; DD60 86 AB   
        jsr SYNCHR                 ; DD62 20 E8 DA
        inc $9D                    ; DD65 E6 9D   
        beq LDD50                  ; DD67 F0 E7    ; laco (volta)
LDD69:
        rts                        ; DD69 60      
        .byte $84,$20,$00,$00,$00                     ; DD6A |. ...|
DIV10:
        jsr MOVAF                  ; DD6F 20 7D DE
        lda #$6A                   ; DD72 A9 6A    ; "j"
        ldy #$DD                   ; DD74 A0 DD    ; "]" (c/ bit 7)
        ldx #$00                   ; DD76 A2 00   
LDD78:
        stx $AB                    ; DD78 86 AB   
LDD7A:
        jsr MOVFM                  ; DD7A 20 13 DE
        jmp FDIVT                  ; DD7D 4C 83 DD
FDIV:
        jsr CONUPK                 ; DD80 20 FD DC
FDIVT:
        beq LDDFB                  ; DD83 F0 76   
        jsr LDE8C                  ; DD85 20 8C DE
        lda #$00                   ; DD88 A9 00   
        sec                        ; DD8A 38      
        sbc $9D                    ; DD8B E5 9D   
        sta $9D                    ; DD8D 85 9D   
        jsr LDD28                  ; DD8F 20 28 DD
        inc $9D                    ; DD92 E6 9D   
        beq LDD50                  ; DD94 F0 BA    ; laco (volta)
        ldx #$FC                   ; DD96 A2 FC    ; "|" (c/ bit 7)
        lda #$01                   ; DD98 A9 01   
LDD9A:
        ldy $A6                    ; DD9A A4 A6   
        cpy $9E                    ; DD9C C4 9E   
        bne LDDB0                  ; DD9E D0 10   
        ldy $A7                    ; DDA0 A4 A7   
LDDA2:
        cpy $9F                    ; DDA2 C4 9F   
        bne LDDB0                  ; DDA4 D0 0A   
        ldy $A8                    ; DDA6 A4 A8   
        cpy $A0                    ; DDA8 C4 A0   
        bne LDDB0                  ; DDAA D0 04   
        ldy $A9                    ; DDAC A4 A9   
        cpy $A1                    ; DDAE C4 A1   
LDDB0:
        php                        ; DDB0 08      
        rol a                      ; DDB1 2A      
        bcc LDDBD                  ; DDB2 90 09   
        inx                        ; DDB4 E8      
        sta $65,x                  ; DDB5 95 65   
        beq LDDEB                  ; DDB7 F0 32   
        bpl LDDEF                  ; DDB9 10 34   
        lda #$01                   ; DDBB A9 01   
LDDBD:
        plp                        ; DDBD 28      
        bcs LDDCE                  ; DDBE B0 0E   
LDDC0:
        asl $A9                    ; DDC0 06 A9   
        rol $A8                    ; DDC2 26 A8   
        rol $A7                    ; DDC4 26 A7   
        rol $A6                    ; DDC6 26 A6   
        bcs LDDB0                  ; DDC8 B0 E6    ; laco (volta)
        bmi LDD9A                  ; DDCA 30 CE    ; laco (volta)
        bpl LDDB0                  ; DDCC 10 E2    ; laco (volta)
LDDCE:
        tay                        ; DDCE A8      
        lda $A9                    ; DDCF A5 A9   
        sbc $A1                    ; DDD1 E5 A1   
        sta $A9                    ; DDD3 85 A9   
        lda $A8                    ; DDD5 A5 A8   
        sbc $A0                    ; DDD7 E5 A0   
        sta $A8                    ; DDD9 85 A8   
        lda $A7                    ; DDDB A5 A7   
        sbc $9F                    ; DDDD E5 9F   
        sta $A7                    ; DDDF 85 A7   
        lda $A6                    ; DDE1 A5 A6   
        sbc $9E                    ; DDE3 E5 9E   
        sta $A6                    ; DDE5 85 A6   
        tya                        ; DDE7 98      
        jmp LDDC0                  ; DDE8 4C C0 DD
LDDEB:
        lda #$40                   ; DDEB A9 40    ; "@"
        bne LDDBD                  ; DDED D0 CE    ; laco (volta)
LDDEF:
        asl a                      ; DDEF 0A      
        asl a                      ; DDF0 0A      
        asl a                      ; DDF1 0A      
        asl a                      ; DDF2 0A      
        asl a                      ; DDF3 0A      
        asl a                      ; DDF4 0A      
        sta $AC                    ; DDF5 85 AC   
        plp                        ; DDF7 28      
        jmp LDE00                  ; DDF8 4C 00 DE
LDDFB:
        ldx #$86                   ; DDFB A2 86   
        jmp ERROR                  ; DDFD 4C 01 C7
LDE00:
        lda $62                    ; DE00 A5 62   
        sta $9E                    ; DE02 85 9E   
        lda $63                    ; DE04 A5 63   
        sta $9F                    ; DE06 85 9F   
        lda $64                    ; DE08 A5 64   
        sta $A0                    ; DE0A 85 A0   
        lda $65                    ; DE0C A5 65   
        sta $A1                    ; DE0E 85 A1   
        jmp LDB48                  ; DE10 4C 48 DB
MOVFM:
        sta $5E                    ; DE13 85 5E   
        sty $5F                    ; DE15 84 5F   
        ldy #$04                   ; DE17 A0 04   
        lda ($5E),y                ; DE19 B1 5E   
        sta $A1                    ; DE1B 85 A1   
        dey                        ; DE1D 88      
        lda ($5E),y                ; DE1E B1 5E   
        sta $A0                    ; DE20 85 A0   
        dey                        ; DE22 88      
        lda ($5E),y                ; DE23 B1 5E   
        sta $9F                    ; DE25 85 9F   
        dey                        ; DE27 88      
        lda ($5E),y                ; DE28 B1 5E   
        sta $A2                    ; DE2A 85 A2   
        ora #$80                   ; DE2C 09 80   
        sta $9E                    ; DE2E 85 9E   
        dey                        ; DE30 88      
        lda ($5E),y                ; DE31 B1 5E   
        sta $9D                    ; DE33 85 9D   
        sty $AC                    ; DE35 84 AC   
        rts                        ; DE37 60      
MOV2F:
        ldx #$98                   ; DE38 A2 98   
LDE3A:
        bit $93A2                  ; DE3A 2C A2 93
MOVML:
        ldy #$00                   ; DE3D A0 00   
        beq MOVMF                  ; DE3F F0 04   
LDE41:
        ldx $85                    ; DE41 A6 85   
        ldy $86                    ; DE43 A4 86   
MOVMF:
        jsr LDE8C                  ; DE45 20 8C DE
        stx $5E                    ; DE48 86 5E   
        sty $5F                    ; DE4A 84 5F   
        ldy #$04                   ; DE4C A0 04   
        lda $A1                    ; DE4E A5 A1   
        sta ($5E),y                ; DE50 91 5E   
        dey                        ; DE52 88      
        lda $A0                    ; DE53 A5 A0   
        sta ($5E),y                ; DE55 91 5E   
        dey                        ; DE57 88      
        lda $9F                    ; DE58 A5 9F   
        sta ($5E),y                ; DE5A 91 5E   
        dey                        ; DE5C 88      
        lda $A2                    ; DE5D A5 A2   
        ora #$7F                   ; DE5F 09 7F   
        and $9E                    ; DE61 25 9E   
        sta ($5E),y                ; DE63 91 5E   
        dey                        ; DE65 88      
        lda $9D                    ; DE66 A5 9D   
        sta ($5E),y                ; DE68 91 5E   
        sty $AC                    ; DE6A 84 AC   
        rts                        ; DE6C 60      
MOVFA:
        lda $AA                    ; DE6D A5 AA   
LDE6F:
        sta $A2                    ; DE6F 85 A2   
        ldx #$05                   ; DE71 A2 05   
LDE73:
        lda $A4,x                  ; DE73 B5 A4   
        sta $9C,x                  ; DE75 95 9C   
        dex                        ; DE77 CA      
        bne LDE73                  ; DE78 D0 F9    ; laco (volta)
        stx $AC                    ; DE7A 86 AC   
        rts                        ; DE7C 60      
MOVAF:
        jsr LDE8C                  ; DE7D 20 8C DE
LDE80:
        ldx #$06                   ; DE80 A2 06   
LDE82:
        lda $9C,x                  ; DE82 B5 9C   
        sta $A4,x                  ; DE84 95 A4   
        dex                        ; DE86 CA      
        bne LDE82                  ; DE87 D0 F9    ; laco (volta)
        stx $AC                    ; DE89 86 AC   
LDE8B:
        rts                        ; DE8B 60      
LDE8C:
        lda $9D                    ; DE8C A5 9D   
        beq LDE8B                  ; DE8E F0 FB    ; laco (volta)
        asl $AC                    ; DE90 06 AC   
        bcc LDE8B                  ; DE92 90 F7    ; laco (volta)
LDE94:
        jsr LDBE0                  ; DE94 20 E0 DB
        bne LDE8B                  ; DE97 D0 F2    ; laco (volta)
        jmp LDBA9                  ; DE99 4C A9 DB
SIGN:
        lda $9D                    ; DE9C A5 9D   
        beq LDEA9                  ; DE9E F0 09   
LDEA0:
        lda $A2                    ; DEA0 A5 A2   
LDEA2:
        rol a                      ; DEA2 2A      
        lda #$FF                   ; DEA3 A9 FF   
        bcs LDEA9                  ; DEA5 B0 02   
        lda #$01                   ; DEA7 A9 01   
LDEA9:
        rts                        ; DEA9 60      
SNG:
        jsr SIGN                   ; DEAA 20 9C DE
FLOAT:
        sta $9E                    ; DEAD 85 9E   
        lda #$00                   ; DEAF A9 00   
        sta $9F                    ; DEB1 85 9F   
        ldx #$88                   ; DEB3 A2 88   
LDEB5:
        lda $9E                    ; DEB5 A5 9E   
        eor #$FF                   ; DEB7 49 FF   
        rol a                      ; DEB9 2A      
LDEBA:
        lda #$00                   ; DEBA A9 00   
        sta $A1                    ; DEBC 85 A1   
        sta $A0                    ; DEBE 85 A0   
        stx $9D                    ; DEC0 86 9D   
        sta $AC                    ; DEC2 85 AC   
        sta $A2                    ; DEC4 85 A2   
        jmp LDB43                  ; DEC6 4C 43 DB
ABS:
        lsr $A2                    ; DEC9 46 A2   
        rts                        ; DECB 60      
FCOMP:
        sta $60                    ; DECC 85 60   
LDECE:
        sty $61                    ; DECE 84 61   
        ldy #$00                   ; DED0 A0 00   
        lda ($60),y                ; DED2 B1 60   
        iny                        ; DED4 C8      
        tax                        ; DED5 AA      
        beq SIGN                   ; DED6 F0 C4    ; laco (volta)
        lda ($60),y                ; DED8 B1 60   
        eor $A2                    ; DEDA 45 A2   
        bmi LDEA0                  ; DEDC 30 C2    ; laco (volta)
        cpx $9D                    ; DEDE E4 9D   
        bne LDF03                  ; DEE0 D0 21   
        lda ($60),y                ; DEE2 B1 60   
        ora #$80                   ; DEE4 09 80   
        cmp $9E                    ; DEE6 C5 9E   
        bne LDF03                  ; DEE8 D0 19   
        iny                        ; DEEA C8      
        lda ($60),y                ; DEEB B1 60   
        cmp $9F                    ; DEED C5 9F   
        bne LDF03                  ; DEEF D0 12   
        iny                        ; DEF1 C8      
        lda ($60),y                ; DEF2 B1 60   
        cmp $A0                    ; DEF4 C5 A0   
        bne LDF03                  ; DEF6 D0 0B   
        iny                        ; DEF8 C8      
        lda #$7F                   ; DEF9 A9 7F   
        cmp $AC                    ; DEFB C5 AC   
        lda ($60),y                ; DEFD B1 60   
        sbc $A1                    ; DEFF E5 A1   
        beq LDF2B                  ; DF01 F0 28   
LDF03:
        lda $A2                    ; DF03 A5 A2   
        bcc LDF09                  ; DF05 90 02   
        eor #$FF                   ; DF07 49 FF   
LDF09:
        jmp LDEA2                  ; DF09 4C A2 DE
QINT:
        lda $9D                    ; DF0C A5 9D   
        beq LDF5A                  ; DF0E F0 4A   
        sec                        ; DF10 38      
        sbc #$A0                   ; DF11 E9 A0    ; " " (c/ bit 7)
        bit $A2                    ; DF13 24 A2   
        bpl LDF20                  ; DF15 10 09   
        tax                        ; DF17 AA      
        lda #$FF                   ; DF18 A9 FF   
        sta $A4                    ; DF1A 85 A4   
        jsr LDBBE                  ; DF1C 20 BE DB
        txa                        ; DF1F 8A      
LDF20:
        ldx #$9D                   ; DF20 A2 9D   
        cmp #$F9                   ; DF22 C9 F9    ; "y" (c/ bit 7)
        bpl LDF2C                  ; DF24 10 06   
        jsr LDC0A                  ; DF26 20 0A DC
        sty $A4                    ; DF29 84 A4   
LDF2B:
        rts                        ; DF2B 60      
LDF2C:
        tay                        ; DF2C A8      
        lda $A2                    ; DF2D A5 A2   
        and #$80                   ; DF2F 29 80   
        lsr $9E                    ; DF31 46 9E   
        ora $9E                    ; DF33 05 9E   
        sta $9E                    ; DF35 85 9E   
        jsr LDC21                  ; DF37 20 21 DC
        sty $A4                    ; DF3A 84 A4   
        rts                        ; DF3C 60      
INT:
        lda $9D                    ; DF3D A5 9D   
        cmp #$A0                   ; DF3F C9 A0    ; " " (c/ bit 7)
        bcs LDF63                  ; DF41 B0 20   
        jsr QINT                   ; DF43 20 0C DF
        sty $AC                    ; DF46 84 AC   
        lda $A2                    ; DF48 A5 A2   
        sty $A2                    ; DF4A 84 A2   
        eor #$80                   ; DF4C 49 80   
        rol a                      ; DF4E 2A      
        lda #$A0                   ; DF4F A9 A0    ; " " (c/ bit 7)
        sta $9D                    ; DF51 85 9D   
        lda $A1                    ; DF53 A5 A1   
        sta $0D                    ; DF55 85 0D   
        jmp LDB43                  ; DF57 4C 43 DB
LDF5A:
        sta $9E                    ; DF5A 85 9E   
        sta $9F                    ; DF5C 85 9F   
        sta $A0                    ; DF5E 85 A0   
        sta $A1                    ; DF60 85 A1   
        tay                        ; DF62 A8      
LDF63:
        rts                        ; DF63 60      
FIN:
        ldy #$00                   ; DF64 A0 00   
        ldx #$0A                   ; DF66 A2 0A   
LDF68:
        sty $99,x                  ; DF68 94 99   
        dex                        ; DF6A CA      
        bpl LDF68                  ; DF6B 10 FB    ; laco (volta)
        bcc LDF7E                  ; DF6D 90 0F   
        cmp #$2D                   ; DF6F C9 2D    ; "-"
        bne LDF77                  ; DF71 D0 04   
        stx $A3                    ; DF73 86 A3   
        beq LDF7B                  ; DF75 F0 04   
LDF77:
        cmp #$2B                   ; DF77 C9 2B    ; "+"
        bne LDF80                  ; DF79 D0 05   
LDF7B:
        jsr CHRGET                 ; DF7B 20 B1 00
LDF7E:
        bcc LDFDB                  ; DF7E 90 5B   
LDF80:
        cmp #$2E                   ; DF80 C9 2E    ; "."
        beq LDFB2                  ; DF82 F0 2E   
        cmp #$45                   ; DF84 C9 45    ; "E"
        bne LDFB8                  ; DF86 D0 30   
        jsr CHRGET                 ; DF88 20 B1 00
        bcc LDFA4                  ; DF8B 90 17   
        cmp #$C9                   ; DF8D C9 C9    ; "I" (c/ bit 7)
        beq LDF9F                  ; DF8F F0 0E   
        cmp #$2D                   ; DF91 C9 2D    ; "-"
        beq LDF9F                  ; DF93 F0 0A   
        cmp #$C8                   ; DF95 C9 C8    ; "H" (c/ bit 7)
        beq LDFA1                  ; DF97 F0 08   
        cmp #$2B                   ; DF99 C9 2B    ; "+"
        beq LDFA1                  ; DF9B F0 04   
        bne LDFA6                  ; DF9D D0 07   
LDF9F:
        ror $9C                    ; DF9F 66 9C   
LDFA1:
        jsr CHRGET                 ; DFA1 20 B1 00
LDFA4:
        bcc LE002                  ; DFA4 90 5C   
LDFA6:
        bit $9C                    ; DFA6 24 9C   
        bpl LDFB8                  ; DFA8 10 0E   
        lda #$00                   ; DFAA A9 00   
        sec                        ; DFAC 38      
        sbc $9A                    ; DFAD E5 9A   
        jmp LDFBA                  ; DFAF 4C BA DF
LDFB2:
        ror $9B                    ; DFB2 66 9B   
        bit $9B                    ; DFB4 24 9B   
        bvc LDF7B                  ; DFB6 50 C3    ; laco (volta)
LDFB8:
        lda $9A                    ; DFB8 A5 9A   
LDFBA:
        sec                        ; DFBA 38      
        sbc $99                    ; DFBB E5 99   
        sta $9A                    ; DFBD 85 9A   
        beq LDFD3                  ; DFBF F0 12   
        bpl LDFCC                  ; DFC1 10 09   
LDFC3:
        jsr DIV10                  ; DFC3 20 6F DD
        inc $9A                    ; DFC6 E6 9A   
        bne LDFC3                  ; DFC8 D0 F9    ; laco (volta)
        beq LDFD3                  ; DFCA F0 07   
LDFCC:
        jsr MUL10                  ; DFCC 20 53 DD
        dec $9A                    ; DFCF C6 9A   
        bne LDFCC                  ; DFD1 D0 F9    ; laco (volta)
LDFD3:
        lda $A3                    ; DFD3 A5 A3   
        bmi LDFD8                  ; DFD5 30 01   
        rts                        ; DFD7 60      
LDFD8:
        jmp NEGOP                  ; DFD8 4C EA E1
LDFDB:
        pha                        ; DFDB 48      
        bit $9B                    ; DFDC 24 9B   
        bpl LDFE2                  ; DFDE 10 02   
        inc $99                    ; DFE0 E6 99   
LDFE2:
        jsr MUL10                  ; DFE2 20 53 DD
        pla                        ; DFE5 68      
        sec                        ; DFE6 38      
        sbc #$30                   ; DFE7 E9 30    ; "0"
        jsr LDFEF                  ; DFE9 20 EF DF
        jmp LDF7B                  ; DFEC 4C 7B DF
LDFEF:
        pha                        ; DFEF 48      
        jsr MOVAF                  ; DFF0 20 7D DE
        pla                        ; DFF3 68      
        jsr FLOAT                  ; DFF4 20 AD DE
        lda $AA                    ; DFF7 A5 AA   
        eor $A2                    ; DFF9 45 A2   
        sta $AB                    ; DFFB 85 AB   
        ldx $9D                    ; DFFD A6 9D   
        jmp FADDT                  ; DFFF 4C DB DA
LE002:
        lda $9A                    ; E002 A5 9A   
        cmp #$0A                   ; E004 C9 0A   
        bcc LE011                  ; E006 90 09   
        lda #$64                   ; E008 A9 64    ; "d"
        bit $9C                    ; E00A 24 9C   
        bmi LE01F                  ; E00C 30 11   
        jmp LDBEF                  ; E00E 4C EF DB
LE011:
        asl a                      ; E011 0A      
        asl a                      ; E012 0A      
        clc                        ; E013 18      
        adc $9A                    ; E014 65 9A   
        asl a                      ; E016 0A      
        clc                        ; E017 18      
        ldy #$00                   ; E018 A0 00   
        adc ($B8),y                ; E01A 71 B8   
        sec                        ; E01C 38      
        sbc #$30                   ; E01D E9 30    ; "0"
LE01F:
        sta $9A                    ; E01F 85 9A   
        jmp LDFA1                  ; E021 4C A1 DF
        .byte $9B,$3E,$BC,$1F,$FD,$9E,$6E,$6B         ; E024 |.><.}.nk|
        .byte $27,$FD,$9E,$6E,$6B,$28,$00             ; E02C |'}.nk(.|
INPRT:
        lda #$47                   ; E033 A9 47    ; "G"
        ldy #$C6                   ; E035 A0 C6    ; "F" (c/ bit 7)
        jsr LE04B                  ; E037 20 4B E0
        lda $76                    ; E03A A5 76   
        ldx CURLIN                 ; E03C A6 75   
LINPRT:
        sta $9E                    ; E03E 85 9E   
        stx $9F                    ; E040 86 9F   
LE042:
        ldx #$90                   ; E042 A2 90   
        sec                        ; E044 38      
        jsr LDEBA                  ; E045 20 BA DE
PRNTFAC:
        jsr LE04E                  ; E048 20 4E E0
LE04B:
        jmp STROUT                 ; E04B 4C 5F CE
LE04E:
        ldy #$01                   ; E04E A0 01   
LE050:
        lda #$2D                   ; E050 A9 2D    ; "-"
        dey                        ; E052 88      
        bit $A2                    ; E053 24 A2   
        bpl LE05B                  ; E055 10 04   
        iny                        ; E057 C8      
        sta a:$00FF,y              ; E058 99 FF 00
LE05B:
        sta $A2                    ; E05B 85 A2   
        sty $AD                    ; E05D 84 AD   
        iny                        ; E05F C8      
        lda #$30                   ; E060 A9 30    ; "0"
        ldx $9D                    ; E062 A6 9D   
        bne LE069                  ; E064 D0 03   
        jmp LE171                  ; E066 4C 71 E1
LE069:
        lda #$00                   ; E069 A9 00   
        cpx #$80                   ; E06B E0 80   
        beq LE071                  ; E06D F0 02   
        bcs LE07A                  ; E06F B0 09   
LE071:
        lda #$2E                   ; E071 A9 2E    ; "."
        ldy #$E0                   ; E073 A0 E0    ; "`" (c/ bit 7)
        jsr FMULT                  ; E075 20 99 DC
        lda #$F7                   ; E078 A9 F7    ; "w" (c/ bit 7)
LE07A:
        sta $99                    ; E07A 85 99   
LE07C:
        lda #$29                   ; E07C A9 29    ; ")"
        ldy #$E0                   ; E07E A0 E0    ; "`" (c/ bit 7)
        jsr FCOMP                  ; E080 20 CC DE
        beq LE0A3                  ; E083 F0 1E   
        bpl LE099                  ; E085 10 12   
LE087:
        lda #$24                   ; E087 A9 24    ; "$"
        ldy #$E0                   ; E089 A0 E0    ; "`" (c/ bit 7)
        jsr FCOMP                  ; E08B 20 CC DE
        beq LE092                  ; E08E F0 02   
        bpl LE0A0                  ; E090 10 0E   
LE092:
        jsr MUL10                  ; E092 20 53 DD
        dec $99                    ; E095 C6 99   
        bne LE087                  ; E097 D0 EE    ; laco (volta)
LE099:
        jsr DIV10                  ; E099 20 6F DD
        inc $99                    ; E09C E6 99   
        bne LE07C                  ; E09E D0 DC    ; laco (volta)
LE0A0:
        jsr FADDH                  ; E0A0 20 BA DA
LE0A3:
        jsr QINT                   ; E0A3 20 0C DF
        ldx #$01                   ; E0A6 A2 01   
        lda $99                    ; E0A8 A5 99   
        clc                        ; E0AA 18      
        adc #$0A                   ; E0AB 69 0A   
        bmi LE0B8                  ; E0AD 30 09   
        cmp #$0B                   ; E0AF C9 0B   
        bcs LE0B9                  ; E0B1 B0 06   
        adc #$FF                   ; E0B3 69 FF   
        tax                        ; E0B5 AA      
        lda #$02                   ; E0B6 A9 02   
LE0B8:
        sec                        ; E0B8 38      
LE0B9:
        sbc #$02                   ; E0B9 E9 02   
        sta $9A                    ; E0BB 85 9A   
        stx $99                    ; E0BD 86 99   
        txa                        ; E0BF 8A      
        beq LE0C4                  ; E0C0 F0 02   
        bpl LE0D7                  ; E0C2 10 13   
LE0C4:
        ldy $AD                    ; E0C4 A4 AD   
        lda #$2E                   ; E0C6 A9 2E    ; "."
        iny                        ; E0C8 C8      
        sta a:$00FF,y              ; E0C9 99 FF 00
        txa                        ; E0CC 8A      
        beq LE0D5                  ; E0CD F0 06   
        lda #$30                   ; E0CF A9 30    ; "0"
        iny                        ; E0D1 C8      
        sta a:$00FF,y              ; E0D2 99 FF 00
LE0D5:
        sty $AD                    ; E0D5 84 AD   
LE0D7:
        ldy #$00                   ; E0D7 A0 00   
        ldx #$80                   ; E0D9 A2 80   
LE0DB:
        lda $A1                    ; E0DB A5 A1   
        clc                        ; E0DD 18      
        adc $E186,y                ; E0DE 79 86 E1
        sta $A1                    ; E0E1 85 A1   
        lda $A0                    ; E0E3 A5 A0   
        adc $E185,y                ; E0E5 79 85 E1
        sta $A0                    ; E0E8 85 A0   
        lda $9F                    ; E0EA A5 9F   
        adc $E184,y                ; E0EC 79 84 E1
        sta $9F                    ; E0EF 85 9F   
        lda $9E                    ; E0F1 A5 9E   
        adc $E183,y                ; E0F3 79 83 E1
        sta $9E                    ; E0F6 85 9E   
        inx                        ; E0F8 E8      
        bcs LE0FF                  ; E0F9 B0 04   
        bpl LE0DB                  ; E0FB 10 DE    ; laco (volta)
        bmi LE101                  ; E0FD 30 02   
LE0FF:
        bmi LE0DB                  ; E0FF 30 DA    ; laco (volta)
LE101:
        txa                        ; E101 8A      
        bcc LE108                  ; E102 90 04   
        eor #$FF                   ; E104 49 FF   
        adc #$0A                   ; E106 69 0A   
LE108:
        adc #$2F                   ; E108 69 2F    ; "/"
        iny                        ; E10A C8      
        iny                        ; E10B C8      
        iny                        ; E10C C8      
        iny                        ; E10D C8      
        sty $83                    ; E10E 84 83   
        ldy $AD                    ; E110 A4 AD   
        iny                        ; E112 C8      
        tax                        ; E113 AA      
        and #$7F                   ; E114 29 7F   
        sta a:$00FF,y              ; E116 99 FF 00
        dec $99                    ; E119 C6 99   
        bne LE123                  ; E11B D0 06   
        lda #$2E                   ; E11D A9 2E    ; "."
        iny                        ; E11F C8      
        sta a:$00FF,y              ; E120 99 FF 00
LE123:
        sty $AD                    ; E123 84 AD   
        ldy $83                    ; E125 A4 83   
        txa                        ; E127 8A      
        eor #$FF                   ; E128 49 FF   
        and #$80                   ; E12A 29 80   
        tax                        ; E12C AA      
        cpy #$24                   ; E12D C0 24    ; "$"
        bne LE0DB                  ; E12F D0 AA    ; laco (volta)
        ldy $AD                    ; E131 A4 AD   
LE133:
        lda a:$00FF,y              ; E133 B9 FF 00
        dey                        ; E136 88      
        cmp #$30                   ; E137 C9 30    ; "0"
        beq LE133                  ; E139 F0 F8    ; laco (volta)
        cmp #$2E                   ; E13B C9 2E    ; "."
        beq LE140                  ; E13D F0 01   
        iny                        ; E13F C8      
LE140:
        lda #$2B                   ; E140 A9 2B    ; "+"
        ldx $9A                    ; E142 A6 9A   
        beq LE174                  ; E144 F0 2E   
        bpl LE150                  ; E146 10 08   
        lda #$00                   ; E148 A9 00   
        sec                        ; E14A 38      
        sbc $9A                    ; E14B E5 9A   
        tax                        ; E14D AA      
        lda #$2D                   ; E14E A9 2D    ; "-"
LE150:
        sta $0101,y                ; E150 99 01 01
        lda #$45                   ; E153 A9 45    ; "E"
        sta $0100,y                ; E155 99 00 01
        txa                        ; E158 8A      
        ldx #$2F                   ; E159 A2 2F    ; "/"
        sec                        ; E15B 38      
LE15C:
        inx                        ; E15C E8      
        sbc #$0A                   ; E15D E9 0A   
        bcs LE15C                  ; E15F B0 FB    ; laco (volta)
        adc #$3A                   ; E161 69 3A    ; ":"
        sta $0103,y                ; E163 99 03 01
        txa                        ; E166 8A      
        sta $0102,y                ; E167 99 02 01
        lda #$00                   ; E16A A9 00   
        sta $0104,y                ; E16C 99 04 01
        beq LE179                  ; E16F F0 08   
LE171:
        sta a:$00FF,y              ; E171 99 FF 00
LE174:
        lda #$00                   ; E174 A9 00   
        sta $0100,y                ; E176 99 00 01
LE179:
        lda #$00                   ; E179 A9 00   
        ldy #$01                   ; E17B A0 01   
        rts                        ; E17D 60      
        .byte $80,$00,$00,$00,$00,$FA,$0A,$1F         ; E17E |.....z..|
        .byte $00,$00,$98,$96,$80,$FF,$F0,$BD         ; E186 |......p=|
        .byte $C0,$00,$01,$86,$A0,$FF,$FF,$D8         ; E18E |@... ..X|
        .byte $F0,$00,$00,$03,$E8,$FF,$FF,$FF         ; E196 |p...h...|
        .byte $9C,$00,$00,$00,$0A,$FF,$FF,$FF         ; E19E |........|
        .byte $FF                                     ; E1A6 |.|
SQR:
        jsr MOVAF                  ; E1A7 20 7D DE
        lda #$7E                   ; E1AA A9 7E    ; "~"
        ldy #$E1                   ; E1AC A0 E1    ; "a" (c/ bit 7)
        jsr MOVFM                  ; E1AE 20 13 DE
FPWRT:
        beq EXP                    ; E1B1 F0 70   
        lda $A5                    ; E1B3 A5 A5   
        bne LE1BA                  ; E1B5 D0 03   
        jmp LDB6A                  ; E1B7 4C 6A DB
LE1BA:
        ldx #$8A                   ; E1BA A2 8A   
        ldy #$00                   ; E1BC A0 00   
        jsr MOVMF                  ; E1BE 20 45 DE
        lda $AA                    ; E1C1 A5 AA   
        bpl LE1D4                  ; E1C3 10 0F   
        jsr INT                    ; E1C5 20 3D DF
        lda #$8A                   ; E1C8 A9 8A   
        ldy #$00                   ; E1CA A0 00   
        jsr FCOMP                  ; E1CC 20 CC DE
        bne LE1D4                  ; E1CF D0 03   
        tya                        ; E1D1 98      
        ldy $0D                    ; E1D2 A4 0D   
LE1D4:
        jsr LDE6F                  ; E1D4 20 6F DE
        tya                        ; E1D7 98      
        pha                        ; E1D8 48      
        jsr LOG                    ; E1D9 20 5B DC
        lda #$8A                   ; E1DC A9 8A   
        ldy #$00                   ; E1DE A0 00   
        jsr FMULT                  ; E1E0 20 99 DC
        jsr EXP                    ; E1E3 20 23 E2
        pla                        ; E1E6 68      
        lsr a                      ; E1E7 4A      
        bcc LE1F4                  ; E1E8 90 0A   
NEGOP:
        lda $9D                    ; E1EA A5 9D   
        beq LE1F4                  ; E1EC F0 06   
        lda $A2                    ; E1EE A5 A2   
        eor #$FF                   ; E1F0 49 FF   
        sta $A2                    ; E1F2 85 A2   
LE1F4:
        rts                        ; E1F4 60      
        .byte $81,$38,$AA,$3B,$29,$07,$71,$34         ; E1F5 |.8*;).q4|
        .byte $58,$3E,$56,$74,$16,$7E,$B3,$1B         ; E1FD |X>Vt.~3.|
        .byte $77,$2F,$EE,$E3,$85,$7A,$1D,$84         ; E205 |w/nc.z..|
        .byte $1C,$2A,$7C,$63,$59,$58,$0A,$7E         ; E20D |.*|cYX.~|
        .byte $75,$FD,$E7,$C6,$80,$31,$72,$18         ; E215 |u}gF.1r.|
        .byte $10,$81,$00,$00,$00,$00                 ; E21D |......|
EXP:
        lda #$F5                   ; E223 A9 F5    ; "u" (c/ bit 7)
        ldy #$E1                   ; E225 A0 E1    ; "a" (c/ bit 7)
        jsr FMULT                  ; E227 20 99 DC
        lda $AC                    ; E22A A5 AC   
        adc #$50                   ; E22C 69 50    ; "P"
        bcc LE233                  ; E22E 90 03   
        jsr LDE94                  ; E230 20 94 DE
LE233:
        sta $92                    ; E233 85 92   
        jsr LDE80                  ; E235 20 80 DE
        lda $9D                    ; E238 A5 9D   
        cmp #$88                   ; E23A C9 88   
        bcc LE241                  ; E23C 90 03   
LE23E:
        jsr LDD45                  ; E23E 20 45 DD
LE241:
        jsr INT                    ; E241 20 3D DF
        lda $0D                    ; E244 A5 0D   
        clc                        ; E246 18      
        adc #$81                   ; E247 69 81   
        beq LE23E                  ; E249 F0 F3    ; laco (volta)
        sec                        ; E24B 38      
        sbc #$01                   ; E24C E9 01   
        pha                        ; E24E 48      
        ldx #$05                   ; E24F A2 05   
LE251:
        lda $A5,x                  ; E251 B5 A5   
        ldy $9D,x                  ; E253 B4 9D   
        sta $9D,x                  ; E255 95 9D   
        sty $A5,x                  ; E257 94 A5   
        dex                        ; E259 CA      
        bpl LE251                  ; E25A 10 F5    ; laco (volta)
        lda $92                    ; E25C A5 92   
        sta $AC                    ; E25E 85 AC   
        jsr FSUBT                  ; E260 20 C4 DA
        jsr NEGOP                  ; E263 20 EA E1
        lda #$FA                   ; E266 A9 FA    ; "z" (c/ bit 7)
        ldy #$E1                   ; E268 A0 E1    ; "a" (c/ bit 7)
        jsr LE28C                  ; E26A 20 8C E2
        lda #$00                   ; E26D A9 00   
        sta $AB                    ; E26F 85 AB   
        pla                        ; E271 68      
        jsr LDD2A                  ; E272 20 2A DD
        rts                        ; E275 60      
LE276:
        sta $AD                    ; E276 85 AD   
        sty $AE                    ; E278 84 AE   
        jsr MOV1F                  ; E27A 20 3B DE
        lda #$93                   ; E27D A9 93   
        jsr FMULT                  ; E27F 20 99 DC
        jsr LE290                  ; E282 20 90 E2
        lda #$93                   ; E285 A9 93   
        ldy #$00                   ; E287 A0 00   
        jmp FMULT                  ; E289 4C 99 DC
LE28C:
        sta $AD                    ; E28C 85 AD   
        sty $AE                    ; E28E 84 AE   
LE290:
        jsr MOV2F                  ; E290 20 38 DE
        lda ($AD),y                ; E293 B1 AD   
        sta $A3                    ; E295 85 A3   
        ldy $AD                    ; E297 A4 AD   
        iny                        ; E299 C8      
        tya                        ; E29A 98      
        bne LE29F                  ; E29B D0 02   
        inc $AE                    ; E29D E6 AE   
LE29F:
        sta $AD                    ; E29F 85 AD   
        ldy $AE                    ; E2A1 A4 AE   
LE2A3:
        jsr FMULT                  ; E2A3 20 99 DC
        lda $AD                    ; E2A6 A5 AD   
        ldy $AE                    ; E2A8 A4 AE   
        clc                        ; E2AA 18      
        adc #$05                   ; E2AB 69 05   
        bcc LE2B0                  ; E2AD 90 01   
        iny                        ; E2AF C8      
LE2B0:
        sta $AD                    ; E2B0 85 AD   
        sty $AE                    ; E2B2 84 AE   
        jsr FADD                   ; E2B4 20 D8 DA
        lda #$98                   ; E2B7 A9 98   
        ldy #$00                   ; E2B9 A0 00   
        dec $A3                    ; E2BB C6 A3   
        bne LE2A3                  ; E2BD D0 E4    ; laco (volta)
LE2BF:
        rts                        ; E2BF 60      
        .byte $98,$35,$44,$7A,$68,$28,$B1,$46         ; E2C0 |.5Dzh(1F|
RND:
        jsr SIGN                   ; E2C8 20 9C DE
        tax                        ; E2CB AA      
        bmi LE2E6                  ; E2CC 30 18   
        lda #$C9                   ; E2CE A9 C9    ; "I" (c/ bit 7)
        ldy #$00                   ; E2D0 A0 00   
        jsr MOVFM                  ; E2D2 20 13 DE
        txa                        ; E2D5 8A      
        beq LE2BF                  ; E2D6 F0 E7    ; laco (volta)
        lda #$C0                   ; E2D8 A9 C0    ; "@" (c/ bit 7)
        ldy #$E2                   ; E2DA A0 E2    ; "b" (c/ bit 7)
        jsr FMULT                  ; E2DC 20 99 DC
        lda #$C4                   ; E2DF A9 C4    ; "D" (c/ bit 7)
        ldy #$E2                   ; E2E1 A0 E2    ; "b" (c/ bit 7)
        jsr FADD                   ; E2E3 20 D8 DA
LE2E6:
        ldx $A1                    ; E2E6 A6 A1   
        lda $9E                    ; E2E8 A5 9E   
        sta $A1                    ; E2EA 85 A1   
        stx $9E                    ; E2EC 86 9E   
        lda #$00                   ; E2EE A9 00   
        sta $A2                    ; E2F0 85 A2   
        lda $9D                    ; E2F2 A5 9D   
        sta $AC                    ; E2F4 85 AC   
        lda #$80                   ; E2F6 A9 80   
        sta $9D                    ; E2F8 85 9D   
        jsr LDB48                  ; E2FA 20 48 DB
        ldx #$C9                   ; E2FD A2 C9    ; "I" (c/ bit 7)
        ldy #$00                   ; E2FF A0 00   
LE301:
        jmp MOVMF                  ; E301 4C 45 DE
        lda #$80                   ; E304 A9 80   
        ldy #$E3                   ; E306 A0 E3    ; "c" (c/ bit 7)
        jsr FADD                   ; E308 20 D8 DA
LE30B:
        jsr MOVAF                  ; E30B 20 7D DE
        lda #$85                   ; E30E A9 85   
        ldy #$E3                   ; E310 A0 E3    ; "c" (c/ bit 7)
        ldx $AA                    ; E312 A6 AA   
        jsr LDD78                  ; E314 20 78 DD
        jsr MOVAF                  ; E317 20 7D DE
        jsr INT                    ; E31A 20 3D DF
        lda #$00                   ; E31D A9 00   
        sta $AB                    ; E31F 85 AB   
        jsr FSUBT                  ; E321 20 C4 DA
        lda #$8A                   ; E324 A9 8A   
        ldy #$E3                   ; E326 A0 E3    ; "c" (c/ bit 7)
        jsr FSUB                   ; E328 20 C1 DA
        lda $A2                    ; E32B A5 A2   
        pha                        ; E32D 48      
        bpl LE33D                  ; E32E 10 0D   
        jsr FADDH                  ; E330 20 BA DA
        lda $A2                    ; E333 A5 A2   
        bmi LE340                  ; E335 30 09   
        lda $16                    ; E337 A5 16   
        eor #$FF                   ; E339 49 FF   
        sta $16                    ; E33B 85 16   
LE33D:
        jsr NEGOP                  ; E33D 20 EA E1
LE340:
        lda #$8A                   ; E340 A9 8A   
        ldy #$E3                   ; E342 A0 E3    ; "c" (c/ bit 7)
        jsr FADD                   ; E344 20 D8 DA
        pla                        ; E347 68      
        bpl LE34D                  ; E348 10 03   
        jsr NEGOP                  ; E34A 20 EA E1
LE34D:
        lda #$8F                   ; E34D A9 8F   
        ldy #$E3                   ; E34F A0 E3    ; "c" (c/ bit 7)
        jmp LE276                  ; E351 4C 76 E2
TAN:
        jsr MOV1F                  ; E354 20 3B DE
        lda #$00                   ; E357 A9 00   
        sta $16                    ; E359 85 16   
        jsr LE30B                  ; E35B 20 0B E3
        ldx #$8A                   ; E35E A2 8A   
        ldy #$00                   ; E360 A0 00   
        jsr LE301                  ; E362 20 01 E3
        lda #$93                   ; E365 A9 93   
        ldy #$00                   ; E367 A0 00   
        jsr MOVFM                  ; E369 20 13 DE
        lda #$00                   ; E36C A9 00   
        sta $A2                    ; E36E 85 A2   
        lda $16                    ; E370 A5 16   
        jsr LE37C                  ; E372 20 7C E3
        lda #$8A                   ; E375 A9 8A   
        ldy #$00                   ; E377 A0 00   
        jmp FDIV                   ; E379 4C 80 DD
LE37C:
        pha                        ; E37C 48      
        jmp LE33D                  ; E37D 4C 3D E3
        .byte $81,$49,$0F,$DA,$A2,$83,$49,$0F         ; E380 |.I.Z".I.|
        .byte $DA,$A2,$7F,$00,$00,$00,$00,$05         ; E388 |Z"......|
        .byte $84,$E6,$1A,$2D,$1B,$86,$28,$07         ; E390 |.f.-..(.|
        .byte $FB,$F8,$87,$99,$68,$89,$01,$87         ; E398 |{x..h...|
        .byte $23,$35,$DF,$E1,$86,$A5,$5D,$E7         ; E3A0 |#5_a.%]g|
        .byte $28,$83,$49,$0F,$DA,$A2,$A6,$D3         ; E3A8 |(.I.Z"&S|
        .byte $C1,$C8,$D4,$C8,$D5,$C4,$CE,$CA         ; E3B0 |AHTHUDNJ|
ATN:
        lda $A2                    ; E3B8 A5 A2   
        pha                        ; E3BA 48      
        bpl LE3C0                  ; E3BB 10 03   
        jsr NEGOP                  ; E3BD 20 EA E1
LE3C0:
        lda $9D                    ; E3C0 A5 9D   
        pha                        ; E3C2 48      
        cmp #$81                   ; E3C3 C9 81   
        bcc LE3CE                  ; E3C5 90 07   
        lda #$2D                   ; E3C7 A9 2D    ; "-"
        ldy #$DC                   ; E3C9 A0 DC    ; "\" (c/ bit 7)
        jsr FDIV                   ; E3CB 20 80 DD
LE3CE:
        lda #$E8                   ; E3CE A9 E8    ; "h" (c/ bit 7)
        ldy #$E3                   ; E3D0 A0 E3    ; "c" (c/ bit 7)
        jsr LE276                  ; E3D2 20 76 E2
        pla                        ; E3D5 68      
        cmp #$81                   ; E3D6 C9 81   
        bcc LE3E1                  ; E3D8 90 07   
        lda #$80                   ; E3DA A9 80   
        ldy #$E3                   ; E3DC A0 E3    ; "c" (c/ bit 7)
        jsr FSUB                   ; E3DE 20 C1 DA
LE3E1:
        pla                        ; E3E1 68      
        bpl LE3E7                  ; E3E2 10 03   
        jmp NEGOP                  ; E3E4 4C EA E1
LE3E7:
        rts                        ; E3E7 60      
        .byte $0B,$76,$B3,$83,$BD,$D3,$79,$1E         ; E3E8 |.v3.=Sy.|
        .byte $F4,$A6,$F5,$7B,$83,$FC,$B0,$10         ; E3F0 |t&u{.|0.|
        .byte $7C,$0C,$1F,$67,$CA,$7C,$DE,$53         ; E3F8 ||..gJ|^S|
        .byte $CB,$C1,$7D,$14,$64,$70,$4C,$7D         ; E400 |KA}.dpL}|
        .byte $B7,$EA,$51,$7A,$7D,$63,$30,$88         ; E408 |7jQz}c0.|
        .byte $7E,$7E,$92,$44,$99,$3A,$7E,$4C         ; E410 |~~.D.:~L|
        .byte $CC,$91,$C7,$7F,$AA,$AA,$AA,$13         ; E418 |L.G.***.|
        sta ($00,x)                ; E420 81 00   
        brk                        ; E422 00      
        brk                        ; E423 00      
LE424:
        brk                        ; E424 00      
LE425:
        inc $B8                    ; E425 E6 B8   
        bne LE42B                  ; E427 D0 02   
        inc $B9                    ; E429 E6 B9   
LE42B:
        lda LDD7A                  ; E42B AD 7A DD
        cmp #$3A                   ; E42E C9 3A    ; ":"
        bcs LE43C                  ; E430 B0 0A   
        cmp #$20                   ; E432 C9 20    ; " "
        beq LE425                  ; E434 F0 EF    ; laco (volta)
        sec                        ; E436 38      
        sbc #$30                   ; E437 E9 30    ; "0"
        sec                        ; E439 38      
        sbc #$D0                   ; E43A E9 D0    ; "P" (c/ bit 7)
LE43C:
        rts                        ; E43C 60      
        .byte $80,$4F,$C7,$52,$58                     ; E43D |.OGRX|
LE442:
        ldx #$FF                   ; E442 A2 FF   
        stx $76                    ; E444 86 76   
        ldx #$FB                   ; E446 A2 FB    ; "{" (c/ bit 7)
        txs                        ; E448 9A      
        lda #$42                   ; E449 A9 42    ; "B"
        ldy #$E4                   ; E44B A0 E4    ; "d" (c/ bit 7)
        sta $01                    ; E44D 85 01   
        sty $02                    ; E44F 84 02   
        sta $04                    ; E451 85 04   
        sty $05                    ; E453 84 05   
        jsr LE5DA                  ; E455 20 DA E5
        lda #$4C                   ; E458 A9 4C    ; "L"
        sta $00                    ; E45A 85 00   
        sta $03                    ; E45C 85 03   
        sta $90                    ; E45E 85 90   
        sta $0A                    ; E460 85 0A   
        lda #$B3                   ; E462 A9 B3    ; "3" (c/ bit 7)
        ldy #$D4                   ; E464 A0 D4    ; "T" (c/ bit 7)
        sta $0B                    ; E466 85 0B   
        sty $0C                    ; E468 84 0C   
        ldx #$1C                   ; E46A A2 1C   
LE46C:
        lda LE424,x                ; E46C BD 24 E4
        sta $B0,x                  ; E46F 95 B0   
        stx $F1                    ; E471 86 F1   
        dex                        ; E473 CA      
        bne LE46C                  ; E474 D0 F6    ; laco (volta)
        stx $F2                    ; E476 86 F2   
        txa                        ; E478 8A      
        sta $A4                    ; E479 85 A4   
        sta $54                    ; E47B 85 54   
        pha                        ; E47D 48      
        lda #$03                   ; E47E A9 03   
        sta $8F                    ; E480 85 8F   
        jsr CRDO                   ; E482 20 20 CE
        lda #$01                   ; E485 A9 01   
        sta $01FD                  ; E487 8D FD 01
        sta $01FC                  ; E48A 8D FC 01
        ldx #$55                   ; E48D A2 55    ; "U"
        stx $52                    ; E48F 86 52   
        lda #$01                   ; E491 A9 01   
        sta $07FF                  ; E493 8D FF 07
        lda #$02                   ; E496 A9 02   
        sta $47FF                  ; E498 8D FF 47
        cmp $07FF                  ; E49B CD FF 07
        bne LE4A9                  ; E49E D0 09   
        lda #$00                   ; E4A0 A9 00   
        sta $0440                  ; E4A2 8D 40 04
        ldy #$1F                   ; E4A5 A0 1F   
        bne LE4D1                  ; E4A7 D0 28   
LE4A9:
        lda #$03                   ; E4A9 A9 03   
        sta $87FF                  ; E4AB 8D FF 87
        eor $87FF                  ; E4AE 4D FF 87
        beq LE4C1                  ; E4B1 F0 0E   
        lda #$01                   ; E4B3 A9 01   
        sta $0440                  ; E4B5 8D 40 04
        lda $0435                  ; E4B8 AD 35 04
        bne LE4CF                  ; E4BB D0 12   
        ldy #$5F                   ; E4BD A0 5F    ; "_"
        bne LE4D1                  ; E4BF D0 10   
LE4C1:
        lda #$02                   ; E4C1 A9 02   
        sta $0440                  ; E4C3 8D 40 04
        lda $0435                  ; E4C6 AD 35 04
        bne LE4CF                  ; E4C9 D0 04   
        ldy #$9F                   ; E4CB A0 9F   
        bne LE4D1                  ; E4CD D0 02   
LE4CF:
        ldy #$5F                   ; E4CF A0 5F    ; "_"
LE4D1:
        lda #$FF                   ; E4D1 A9 FF   
        sta MEMSIZ                 ; E4D3 85 73   
        sty $74                    ; E4D5 84 74   
        sta FRETOP                 ; E4D7 85 6F   
        sty $70                    ; E4D9 84 70   
        sta $71                    ; E4DB 85 71   
        sty $72                    ; E4DD 84 72   
        lda $47                    ; E4DF A5 47   
        bne LE4E7                  ; E4E1 D0 04   
        ldx #$08                   ; E4E3 A2 08   
        bne LE4E9                  ; E4E5 D0 02   
LE4E7:
        ldx #$10                   ; E4E7 A2 10   
LE4E9:
        ldy #$00                   ; E4E9 A0 00   
        sty TXTTAB                 ; E4EB 84 67   
        stx $68                    ; E4ED 86 68   
        sty $D6                    ; E4EF 84 D6   
        tya                        ; E4F1 98      
        sta (TXTTAB),y             ; E4F2 91 67   
        inc TXTTAB                 ; E4F4 E6 67   
        bne LE4FA                  ; E4F6 D0 02   
        inc $68                    ; E4F8 E6 68   
LE4FA:
        lda TXTTAB                 ; E4FA A5 67   
        ldy $68                    ; E4FC A4 68   
        jsr REASON                 ; E4FE 20 D2 C6
        jsr SCRTCH                 ; E501 20 62 C9
        lda $0435                  ; E504 AD 35 04
        beq LE51A                  ; E507 F0 11   
        lda $9FF0                  ; E509 AD F0 9F
        cmp #$01                   ; E50C C9 01   
        bne LE51A                  ; E50E D0 0A   
        lda $9FF1                  ; E510 AD F1 9F
        ldx $9FF2                  ; E513 AE F2 9F
        sta TXTTAB                 ; E516 85 67   
        stx $68                    ; E518 86 68   
LE51A:
        lda #$03                   ; E51A A9 03   
        sta PRGEND                 ; E51C 85 AF   
        lda a:$0068                ; E51E AD 68 00
        sta $B0                    ; E521 85 B0   
        lda #$5F                   ; E523 A9 5F    ; "_"
        ldy #$CE                   ; E525 A0 CE    ; "N" (c/ bit 7)
        sta $04                    ; E527 85 04   
        sty $05                    ; E529 84 05   
        lda #$2B                   ; E52B A9 2B    ; "+"
        ldy #$C7                   ; E52D A0 C7    ; "G" (c/ bit 7)
        sta $01                    ; E52F 85 01   
        sty $02                    ; E531 84 02   
        jmp ($0001)                ; E533 6C 01 00
        jsr FRMNUM                 ; E536 20 8F D0
        jsr GETADR                 ; E539 20 6C DA
        jmp ($0050)                ; E53C 6C 50 00
        .byte $60                                     ; E53F |`|
PLOTFNS:
        jsr GTBYT                  ; E540 20 12 DA
        cpx #$30                   ; E543 E0 30    ; "0"
        bcs LE55A                  ; E545 B0 13   
        stx $F0                    ; E547 86 F0   
        lda #$2C                   ; E549 A9 2C    ; ","
        jsr LD1E8                  ; E54B 20 E8 D1
        jsr GTBYT                  ; E54E 20 12 DA
        cpx #$30                   ; E551 E0 30    ; "0"
        bcs LE55A                  ; E553 B0 05   
        stx $2C                    ; E555 86 2C   
        stx $2D                    ; E557 86 2D   
        rts                        ; E559 60      
LE55A:
        jmp LD4B3                  ; E55A 4C B3 D4
LE55D:
        jsr PLOTFNS                ; E55D 20 40 E5
        cpx $F0                    ; E560 E4 F0   
        bcs LE56C                  ; E562 B0 08   
        lda $F0                    ; E564 A5 F0   
        sta $2C                    ; E566 85 2C   
        sta $2D                    ; E568 85 2D   
        stx $F0                    ; E56A 86 F0   
LE56C:
        lda #$C5                   ; E56C A9 C5    ; "E" (c/ bit 7)
        jsr LD1E8                  ; E56E 20 E8 D1
        jsr GTBYT                  ; E571 20 12 DA
        cpx #$30                   ; E574 E0 30    ; "0"
        bcs LE55A                  ; E576 B0 E2    ; laco (volta)
        rts                        ; E578 60      
        jsr PLOTFNS                ; E579 20 40 E5
        txa                        ; E57C 8A      
        ldy $F0                    ; E57D A4 F0   
        cpy #$28                   ; E57F C0 28    ; "("
        bcs LE55A                  ; E581 B0 D7    ; laco (volta)
        jmp PLOT2                  ; E583 4C 00 F8
HLIN:
        jsr LE55D                  ; E586 20 5D E5
        txa                        ; E589 8A      
        ldy $2C                    ; E58A A4 2C   
        cpy #$28                   ; E58C C0 28    ; "("
        bcs LE55A                  ; E58E B0 CA    ; laco (volta)
        ldy $F0                    ; E590 A4 F0   
        jmp HLINE                  ; E592 4C 19 F8
        jsr LE55D                  ; E595 20 5D E5
        txa                        ; E598 8A      
        tay                        ; E599 A8      
        cpy #$28                   ; E59A C0 28    ; "("
        bcs LE55A                  ; E59C B0 BC    ; laco (volta)
        lda $F0                    ; E59E A5 F0   
        jmp VLINE                  ; E5A0 4C 28 F8
        cmp #$D0                   ; E5A3 C9 D0    ; "P" (c/ bit 7)
        bne LE5AA                  ; E5A5 D0 03   
        jsr CHRGET                 ; E5A7 20 B1 00
LE5AA:
        jsr GTBYT                  ; E5AA 20 12 DA
        txa                        ; E5AD 8A      
        and #$0F                   ; E5AE 29 0F   
        tax                        ; E5B0 AA      
        and #$03                   ; E5B1 29 03   
        bne LE5B9                  ; E5B3 D0 04   
        txa                        ; E5B5 8A      
        lsr a                      ; E5B6 4A      
        lsr a                      ; E5B7 4A      
        tax                        ; E5B8 AA      
LE5B9:
        txa                        ; E5B9 8A      
        jmp SETCOL                 ; E5BA 4C 64 F8
        jsr GTBYT                  ; E5BD 20 12 DA
        dex                        ; E5C0 CA      
        txa                        ; E5C1 8A      
        cmp #$18                   ; E5C2 C9 18   
        bcs LE55A                  ; E5C4 B0 94    ; laco (volta)
        jmp LFB5C                  ; E5C6 4C 5C FB
        jsr GTBYT                  ; E5C9 20 12 DA
        txa                        ; E5CC 8A      
        eor #$FF                   ; E5CD 49 FF   
        tax                        ; E5CF AA      
        inx                        ; E5D0 E8      
        stx $F1                    ; E5D1 86 F1   
        rts                        ; E5D3 60      
        sec                        ; E5D4 38      
        .byte $90                                     ; E5D5 |.|
        clc                        ; E5D6 18      
        ror $F2                    ; E5D7 66 F2   
        rts                        ; E5D9 60      
LE5DA:
        lda #$00                   ; E5DA A9 00   
        .byte $2C                                     ; E5DC |,|
        lda #$7F                   ; E5DD A9 7F   
        ldx #$00                   ; E5DF A2 00   
        sta $32                    ; E5E1 85 32   
        stx $F3                    ; E5E3 86 F3   
        rts                        ; E5E5 60      
        .byte $60                                     ; E5E6 |`|
        jsr FRMNUM                 ; E5E7 20 8F D0
        jsr GETADR                 ; E5EA 20 6C DA
        lda $50                    ; E5ED A5 50   
        cmp STREND                 ; E5EF C5 6D   
        lda $51                    ; E5F1 A5 51   
        sbc $6E                    ; E5F3 E5 6E   
        bcs LE5FA                  ; E5F5 B0 03   
LE5F7:
        jmp LC6FF                  ; E5F7 4C FF C6
LE5FA:
        lda $50                    ; E5FA A5 50   
        sta MEMSIZ                 ; E5FC 85 73   
        sta FRETOP                 ; E5FE 85 6F   
        lda $51                    ; E600 A5 51   
        sta $74                    ; E602 85 74   
        sta $70                    ; E604 85 70   
        rts                        ; E606 60      
        jsr FRMNUM                 ; E607 20 8F D0
        jsr GETADR                 ; E60A 20 6C DA
        lda $50                    ; E60D A5 50   
        cmp MEMSIZ                 ; E60F C5 73   
        lda $51                    ; E611 A5 51   
        sbc $74                    ; E613 E5 74   
        bcs LE5F7                  ; E615 B0 E0    ; laco (volta)
        lda $50                    ; E617 A5 50   
        cmp VARTAB                 ; E619 C5 69   
        lda $51                    ; E61B A5 51   
        sbc $6A                    ; E61D E5 6A   
        bcc LE5F7                  ; E61F 90 D6    ; laco (volta)
        lda $50                    ; E621 A5 50   
        sta VARTAB                 ; E623 85 69   
        lda $51                    ; E625 A5 51   
        sta $6A                    ; E627 85 6A   
        jmp CLEARC                 ; E629 4C 83 C9
        lda #$AB                   ; E62C A9 AB    ; "+" (c/ bit 7)
        jsr LD1E8                  ; E62E 20 E8 D1
        lda $B8                    ; E631 A5 B8   
        sta $F4                    ; E633 85 F4   
        lda $B9                    ; E635 A5 B9   
        sta $F5                    ; E637 85 F5   
        sec                        ; E639 38      
        ror $D8                    ; E63A 66 D8   
        lda CURLIN                 ; E63C A5 75   
        sta $F6                    ; E63E 85 F6   
        lda $76                    ; E640 A5 76   
        sta $F7                    ; E642 85 F7   
        jsr REMN                   ; E644 20 CB CC
        jmp ADDON                  ; E647 4C BD CC
HANDLERR:
        stx $DE                    ; E64A 86 DE   
        ldx $F8                    ; E64C A6 F8   
        stx $DF                    ; E64E 86 DF   
        lda CURLIN                 ; E650 A5 75   
        sta $DA                    ; E652 85 DA   
        lda $76                    ; E654 A5 76   
        sta $DB                    ; E656 85 DB   
        lda OLDTXT                 ; E658 A5 79   
        sta $DC                    ; E65A 85 DC   
        lda $7A                    ; E65C A5 7A   
        sta $DD                    ; E65E 85 DD   
        lda $F4                    ; E660 A5 F4   
        sta $B8                    ; E662 85 B8   
        lda $F5                    ; E664 A5 F5   
        sta $B9                    ; E666 85 B9   
        lda $F6                    ; E668 A5 F6   
        sta CURLIN                 ; E66A 85 75   
        lda $F7                    ; E66C A5 F7   
        sta $76                    ; E66E 85 76   
        jsr CHRGOT                 ; E670 20 B7 00
        jsr GOTO                   ; E673 20 63 CC
        jmp NEWSTT                 ; E676 4C EC CA
RESUME:
        lda $DA                    ; E679 A5 DA   
        sta CURLIN                 ; E67B 85 75   
        lda $DB                    ; E67D A5 DB   
        sta $76                    ; E67F 85 76   
        lda $DC                    ; E681 A5 DC   
        sta $B8                    ; E683 85 B8   
        lda $DD                    ; E685 A5 DD   
        sta $B9                    ; E687 85 B9   
        ldx $DF                    ; E689 A6 DF   
        txs                        ; E68B 9A      
        jmp NEWSTT                 ; E68C 4C EC CA
LE68F:
        jmp LD1F1                  ; E68F 4C F1 D1
        bcs LE68F                  ; E692 B0 FB    ; laco (volta)
        ldx PRGEND                 ; E694 A6 AF   
        stx VARTAB                 ; E696 86 69   
        ldx $B0                    ; E698 A6 B0   
        stx $6A                    ; E69A 86 6A   
        jsr LINGET                 ; E69C 20 31 CD
        jsr FNDLIN                 ; E69F 20 31 C9
        lda $9B                    ; E6A2 A5 9B   
        sta $60                    ; E6A4 85 60   
        lda $9C                    ; E6A6 A5 9C   
        sta $61                    ; E6A8 85 61   
        lda #$2C                   ; E6AA A9 2C    ; ","
        jsr LD1E8                  ; E6AC 20 E8 D1
        jsr LINGET                 ; E6AF 20 31 CD
        inc $50                    ; E6B2 E6 50   
        bne LE6B8                  ; E6B4 D0 02   
        inc $51                    ; E6B6 E6 51   
LE6B8:
        jsr FNDLIN                 ; E6B8 20 31 C9
        lda $9B                    ; E6BB A5 9B   
        cmp $60                    ; E6BD C5 60   
        lda $9C                    ; E6BF A5 9C   
        sbc $61                    ; E6C1 E5 61   
        bcs LE6C6                  ; E6C3 B0 01   
        rts                        ; E6C5 60      
LE6C6:
        ldy #$00                   ; E6C6 A0 00   
LE6C8:
        lda ($9B),y                ; E6C8 B1 9B   
        sta ($60),y                ; E6CA 91 60   
        inc $9B                    ; E6CC E6 9B   
        bne LE6D2                  ; E6CE D0 02   
        inc $9C                    ; E6D0 E6 9C   
LE6D2:
        inc $60                    ; E6D2 E6 60   
        bne LE6D8                  ; E6D4 D0 02   
        inc $61                    ; E6D6 E6 61   
LE6D8:
        lda VARTAB                 ; E6D8 A5 69   
        cmp $9B                    ; E6DA C5 9B   
        lda $6A                    ; E6DC A5 6A   
        sbc $9C                    ; E6DE E5 9C   
        bcs LE6C8                  ; E6E0 B0 E6    ; laco (volta)
        ldx $61                    ; E6E2 A6 61   
        ldy $60                    ; E6E4 A4 60   
        bne LE6E9                  ; E6E6 D0 01   
        dex                        ; E6E8 CA      
LE6E9:
        dey                        ; E6E9 88      
        stx $6A                    ; E6EA 86 6A   
        sty VARTAB                 ; E6EC 84 69   
        jmp LC7E1                  ; E6EE 4C E1 C7
LE6F1:
        lda #$14                   ; E6F1 A9 14   
        sta $22                    ; E6F3 85 22   
        jsr LFC58                  ; E6F5 20 58 FC
        rts                        ; E6F8 60      
        jsr LFC58                  ; E6F9 20 58 FC
        jsr LE6F1                  ; E6FC 20 F1 E6
        lda $C050                  ; E6FF AD 50 C0 ; E/S $C050 (leitura): U36 (74LS259): bit 0 = COR (C050/C051)
        rts                        ; E702 60      
        lda $C051                  ; E703 AD 51 C0 ; E/S $C051 (leitura): 
        lda #$00                   ; E706 A9 00   
        sta a:$0022                ; E708 8D 22 00
        jsr LFC58                  ; E70B 20 58 FC
        rts                        ; E70E 60      
        jsr GETARYPT               ; E70F 20 59 EB
        ldy #$03                   ; E712 A0 03   
        lda ($9B),y                ; E714 B1 9B   
        tax                        ; E716 AA      
        dey                        ; E717 88      
        lda ($9B),y                ; E718 B1 9B   
        sbc #$01                   ; E71A E9 01   
        bcs LE71F                  ; E71C B0 01   
        dex                        ; E71E CA      
LE71F:
        sta $50                    ; E71F 85 50   
        stx $51                    ; E721 86 51   
        jsr LFECD                  ; E723 20 CD FE
        jsr LEB3C                  ; E726 20 3C EB
        jmp LFECD                  ; E729 4C CD FE
        jsr GETARYPT               ; E72C 20 59 EB
        jsr LFEFD                  ; E72F 20 FD FE
        ldy #$02                   ; E732 A0 02   
        lda ($9B),y                ; E734 B1 9B   
        cmp $50                    ; E736 C5 50   
        iny                        ; E738 C8      
        lda ($9B),y                ; E739 B1 9B   
        sbc $51                    ; E73B E5 51   
        bcs LE742                  ; E73D B0 03   
        jmp LC6FF                  ; E73F 4C FF C6
LE742:
        jsr LEB3C                  ; E742 20 3C EB
        jmp LFEFD                  ; E745 4C FD FE
HGR2:
        jsr LFC58                  ; E748 20 58 FC
        lda #$17                   ; E74B A9 17   
        sta $22                    ; E74D 85 22   
HGR:
        jsr LFC58                  ; E74F 20 58 FC
        bit $9855                  ; E752 2C 55 98
        lda $C050                  ; E755 AD 50 C0 ; E/S $C050 (leitura): U36 (74LS259): bit 0 = COR (C050/C051)
        jmp LE764                  ; E758 4C 64 E7
        jsr LFC58                  ; E75B 20 58 FC
        jsr LE6F1                  ; E75E 20 F1 E6
        bit $9854                  ; E761 2C 54 98
LE764:
        lda $C050                  ; E764 AD 50 C0 ; E/S $C050 (leitura): U36 (74LS259): bit 0 = COR (C050/C051)
        lda $48                    ; E767 A5 48   
        sta $E6                    ; E769 85 E6   
        lda $9857                  ; E76B AD 57 98
        lda $9850                  ; E76E AD 50 98
        lda #$00                   ; E771 A9 00   
        sta $1C                    ; E773 85 1C   
BKGND:
        lda $E6                    ; E775 A5 E6   
        sta $1B                    ; E777 85 1B   
        ldy #$00                   ; E779 A0 00   
        sty $1A                    ; E77B 84 1A   
LE77D:
        lda $1C                    ; E77D A5 1C   
        sta ($1A),y                ; E77F 91 1A   
        jsr LE7FE                  ; E781 20 FE E7
        iny                        ; E784 C8      
        bne LE77D                  ; E785 D0 F6    ; laco (volta)
        inc $1B                    ; E787 E6 1B   
        lda $1B                    ; E789 A5 1B   
        and #$1F                   ; E78B 29 1F   
        bne LE77D                  ; E78D D0 EE    ; laco (volta)
        rts                        ; E78F 60      
HPOSN:
        sta $E2                    ; E790 85 E2   
        stx $E0                    ; E792 86 E0   
        sty $E1                    ; E794 84 E1   
        pha                        ; E796 48      
        and #$C0                   ; E797 29 C0    ; "@" (c/ bit 7)
        sta $26                    ; E799 85 26   
        lsr a                      ; E79B 4A      
        lsr a                      ; E79C 4A      
        ora $26                    ; E79D 05 26   
        sta $26                    ; E79F 85 26   
        pla                        ; E7A1 68      
        sta $27                    ; E7A2 85 27   
        asl a                      ; E7A4 0A      
        asl a                      ; E7A5 0A      
        asl a                      ; E7A6 0A      
        rol $27                    ; E7A7 26 27   
        asl a                      ; E7A9 0A      
        rol $27                    ; E7AA 26 27   
        asl a                      ; E7AC 0A      
        ror $26                    ; E7AD 66 26   
        lda $27                    ; E7AF A5 27   
        and #$1F                   ; E7B1 29 1F   
        ora a:$00E6                ; E7B3 0D E6 00
        sta $27                    ; E7B6 85 27   
        txa                        ; E7B8 8A      
        cpy #$00                   ; E7B9 C0 00   
        beq LE7C2                  ; E7BB F0 05   
        ldy #$23                   ; E7BD A0 23    ; "#"
        adc #$04                   ; E7BF 69 04   
LE7C1:
        iny                        ; E7C1 C8      
LE7C2:
        sbc #$07                   ; E7C2 E9 07   
        bcs LE7C1                  ; E7C4 B0 FB    ; laco (volta)
        sty $E5                    ; E7C6 84 E5   
        tax                        ; E7C8 AA      
        lda LE83A,x                ; E7C9 BD 3A E8
        sta $30                    ; E7CC 85 30   
        tya                        ; E7CE 98      
        lsr a                      ; E7CF 4A      
        lda $E4                    ; E7D0 A5 E4   
        sta $1C                    ; E7D2 85 1C   
        bcs LE7FE                  ; E7D4 B0 28   
        rts                        ; E7D6 60      
LE7D7:
        jsr HPOSN                  ; E7D7 20 90 E7
        lda $1C                    ; E7DA A5 1C   
        eor ($26),y                ; E7DC 51 26   
        and $30                    ; E7DE 25 30   
        eor ($26),y                ; E7E0 51 26   
        sta ($26),y                ; E7E2 91 26   
        rts                        ; E7E4 60      
LE7E5:
        bpl LE80A                  ; E7E5 10 23   
        lda $30                    ; E7E7 A5 30   
        lsr a                      ; E7E9 4A      
        bcs LE7F1                  ; E7EA B0 05   
        eor #$C0                   ; E7EC 49 C0    ; "@" (c/ bit 7)
LE7EE:
        sta $30                    ; E7EE 85 30   
        rts                        ; E7F0 60      
LE7F1:
        dey                        ; E7F1 88      
        bpl LE7F6                  ; E7F2 10 02   
        ldy #$27                   ; E7F4 A0 27    ; "'"
LE7F6:
        lda #$C0                   ; E7F6 A9 C0    ; "@" (c/ bit 7)
LE7F8:
        sta $30                    ; E7F8 85 30   
        sty $E5                    ; E7FA 84 E5   
        lda $1C                    ; E7FC A5 1C   
LE7FE:
        asl a                      ; E7FE 0A      
        cmp #$C0                   ; E7FF C9 C0    ; "@" (c/ bit 7)
        bpl LE809                  ; E801 10 06   
        lda $1C                    ; E803 A5 1C   
        eor #$7F                   ; E805 49 7F   
        sta $1C                    ; E807 85 1C   
LE809:
        rts                        ; E809 60      
LE80A:
        lda $30                    ; E80A A5 30   
        asl a                      ; E80C 0A      
        eor #$80                   ; E80D 49 80   
        bmi LE7EE                  ; E80F 30 DD    ; laco (volta)
        lda #$81                   ; E811 A9 81   
        iny                        ; E813 C8      
        cpy #$28                   ; E814 C0 28    ; "("
        bcc LE7F8                  ; E816 90 E0    ; laco (volta)
        ldy #$00                   ; E818 A0 00   
        bcs LE7F8                  ; E81A B0 DC    ; laco (volta)
LE81C:
        clc                        ; E81C 18      
LE81D:
        lda $D1                    ; E81D A5 D1   
        and #$04                   ; E81F 29 04   
        beq LE848                  ; E821 F0 25   
        lda #$7F                   ; E823 A9 7F   
        and $30                    ; E825 25 30   
        and ($26),y                ; E827 31 26   
        bne LE844                  ; E829 D0 19   
        inc $EA                    ; E82B E6 EA   
        lda #$7F                   ; E82D A9 7F   
        and $30                    ; E82F 25 30   
        bpl LE844                  ; E831 10 11   
LE833:
        clc                        ; E833 18      
LE834:
        lda $D1                    ; E834 A5 D1   
        and #$04                   ; E836 29 04   
        beq LE848                  ; E838 F0 0E   
LE83A:
        lda ($26),y                ; E83A B1 26   
        eor $1C                    ; E83C 45 1C   
        and $30                    ; E83E 25 30   
        bne LE844                  ; E840 D0 02   
        inc $EA                    ; E842 E6 EA   
LE844:
        eor ($26),y                ; E844 51 26   
        sta ($26),y                ; E846 91 26   
LE848:
        lda $D1                    ; E848 A5 D1   
        adc $D3                    ; E84A 65 D3   
        and #$03                   ; E84C 29 03   
        cmp #$02                   ; E84E C9 02   
        ror a                      ; E850 6A      
        bcs LE7E5                  ; E851 B0 92    ; laco (volta)
LE853:
        bmi LE885                  ; E853 30 30   
        clc                        ; E855 18      
        lda $27                    ; E856 A5 27   
        bit $E93A                  ; E858 2C 3A E9
        bne LE87F                  ; E85B D0 22   
        asl $26                    ; E85D 06 26   
        bcs LE87B                  ; E85F B0 1A   
        bit $E84D                  ; E861 2C 4D E8
        beq LE86B                  ; E864 F0 05   
        adc #$1F                   ; E866 69 1F   
        sec                        ; E868 38      
        bcs LE87D                  ; E869 B0 12   
LE86B:
        adc #$23                   ; E86B 69 23    ; "#"
        pha                        ; E86D 48      
        lda $26                    ; E86E A5 26   
        adc #$B0                   ; E870 69 B0    ; "0" (c/ bit 7)
        bcs LE876                  ; E872 B0 02   
        adc #$F0                   ; E874 69 F0    ; "p" (c/ bit 7)
LE876:
        sta $26                    ; E876 85 26   
        pla                        ; E878 68      
        bcs LE87D                  ; E879 B0 02   
LE87B:
        adc #$1F                   ; E87B 69 1F   
LE87D:
        ror $26                    ; E87D 66 26   
LE87F:
        adc #$FC                   ; E87F 69 FC    ; "|" (c/ bit 7)
LE881:
        sta $27                    ; E881 85 27   
        rts                        ; E883 60      
        .byte $18                                     ; E884 |.|
LE885:
        lda $27                    ; E885 A5 27   
        adc #$04                   ; E887 69 04   
        bit $E93A                  ; E889 2C 3A E9
        bne LE881                  ; E88C D0 F3    ; laco (volta)
        asl $26                    ; E88E 06 26   
        bcc LE8AB                  ; E890 90 19   
        adc #$E0                   ; E892 69 E0    ; "`" (c/ bit 7)
        clc                        ; E894 18      
        bit $E888                  ; E895 2C 88 E8
        beq LE8AD                  ; E898 F0 13   
        lda $26                    ; E89A A5 26   
        adc #$50                   ; E89C 69 50    ; "P"
        eor #$F0                   ; E89E 49 F0    ; "p" (c/ bit 7)
        beq LE8A4                  ; E8A0 F0 02   
        eor #$F0                   ; E8A2 49 F0    ; "p" (c/ bit 7)
LE8A4:
        sta $26                    ; E8A4 85 26   
        lda a:$00E6                ; E8A6 AD E6 00
        bcc LE8AD                  ; E8A9 90 02   
LE8AB:
        adc #$E0                   ; E8AB 69 E0    ; "`" (c/ bit 7)
LE8AD:
        ror $26                    ; E8AD 66 26   
        bcc LE881                  ; E8AF 90 D0    ; laco (volta)
        pha                        ; E8B1 48      
        lda #$00                   ; E8B2 A9 00   
        sta $E0                    ; E8B4 85 E0   
        sta $E1                    ; E8B6 85 E1   
        sta $E2                    ; E8B8 85 E2   
        pla                        ; E8BA 68      
LE8BB:
        pha                        ; E8BB 48      
        sec                        ; E8BC 38      
        sbc $E0                    ; E8BD E5 E0   
        pha                        ; E8BF 48      
        txa                        ; E8C0 8A      
        sbc $E1                    ; E8C1 E5 E1   
        sta $D3                    ; E8C3 85 D3   
        bcs LE8D1                  ; E8C5 B0 0A   
        pla                        ; E8C7 68      
        eor #$FF                   ; E8C8 49 FF   
        adc #$01                   ; E8CA 69 01   
        pha                        ; E8CC 48      
        lda #$00                   ; E8CD A9 00   
        sbc $D3                    ; E8CF E5 D3   
LE8D1:
        sta $D1                    ; E8D1 85 D1   
        sta $D5                    ; E8D3 85 D5   
        pla                        ; E8D5 68      
        sta $D0                    ; E8D6 85 D0   
LE8D8:
        sta $D4                    ; E8D8 85 D4   
        pla                        ; E8DA 68      
        sta $E0                    ; E8DB 85 E0   
        stx $E1                    ; E8DD 86 E1   
        tya                        ; E8DF 98      
        clc                        ; E8E0 18      
        sbc $E2                    ; E8E1 E5 E2   
        bcc LE8E9                  ; E8E3 90 04   
        eor #$FF                   ; E8E5 49 FF   
        adc #$FE                   ; E8E7 69 FE    ; "~" (c/ bit 7)
LE8E9:
        sta $D2                    ; E8E9 85 D2   
        sty $E2                    ; E8EB 84 E2   
        ror $D3                    ; E8ED 66 D3   
        sec                        ; E8EF 38      
        sbc $D0                    ; E8F0 E5 D0   
        tax                        ; E8F2 AA      
        lda #$FF                   ; E8F3 A9 FF   
        sbc $D1                    ; E8F5 E5 D1   
        sta $1D                    ; E8F7 85 1D   
        ldy $E5                    ; E8F9 A4 E5   
        bcs LE902                  ; E8FB B0 05   
LE8FD:
        asl a                      ; E8FD 0A      
        jsr LE7E5                  ; E8FE 20 E5 E7
        sec                        ; E901 38      
LE902:
        lda $D4                    ; E902 A5 D4   
        adc $D2                    ; E904 65 D2   
        sta $D4                    ; E906 85 D4   
        lda $D5                    ; E908 A5 D5   
        sbc #$00                   ; E90A E9 00   
LE90C:
        sta $D5                    ; E90C 85 D5   
        lda ($26),y                ; E90E B1 26   
        eor $1C                    ; E910 45 1C   
        and $30                    ; E912 25 30   
        eor ($26),y                ; E914 51 26   
        sta ($26),y                ; E916 91 26   
        inx                        ; E918 E8      
        bne LE91F                  ; E919 D0 04   
        inc $1D                    ; E91B E6 1D   
        beq LE981                  ; E91D F0 62   
LE91F:
        lda $D3                    ; E91F A5 D3   
        bcs LE8FD                  ; E921 B0 DA    ; laco (volta)
        jsr LE853                  ; E923 20 53 E8
        clc                        ; E926 18      
        lda $D4                    ; E927 A5 D4   
        adc $D0                    ; E929 65 D0   
        sta $D4                    ; E92B 85 D4   
        lda $D5                    ; E92D A5 D5   
        adc $D1                    ; E92F 65 D1   
        bvc LE90C                  ; E931 50 D9    ; laco (volta)
        sta ($82,x)                ; E933 81 82   
        sty $88                    ; E935 84 88   
        bcc LE8D9                  ; E937 90 A0    ; laco (volta)
        cpy #$1C                   ; E939 C0 1C   
        .byte $FF,$FE,$FA,$F4,$EC,$E1,$D4,$C5         ; E93B |.~ztlaTE|
        .byte $B4,$A1,$8D                             ; E943 |4!.|
HFIN:
        .byte $78,$61,$49,$31,$18,$FF,$A5,$26         ; E946 |xaI1..%&|
        .byte $0A,$A5,$27,$29,$03,$2A,$05,$26         ; E94E |.%').*.&|
        .byte $0A,$0A,$0A,$85,$E2,$A5,$27,$4A         ; E956 |....b%'J|
        .byte $4A,$29,$07,$05,$E2,$85,$E2,$A5         ; E95E |J)..b.b%|
        .byte $E5,$0A,$65,$E5,$0A,$AA,$CA,$A5         ; E966 |e.ee.*J%|
        .byte $30,$29,$7F,$E8,$4A,$D0,$FC,$85         ; E96E |0).hJP|.|
        .byte $E1,$8A,$18,$65,$E5,$90,$02,$E6         ; E976 |a..ee..f|
        .byte $E1,$85,$E0                             ; E97E |a.`|
LE981:
        rts                        ; E981 60      
        stx $1A                    ; E982 86 1A   
        sty $1B                    ; E984 84 1B   
LE986:
        tax                        ; E986 AA      
        lsr a                      ; E987 4A      
        lsr a                      ; E988 4A      
        lsr a                      ; E989 4A      
        lsr a                      ; E98A 4A      
        sta $D3                    ; E98B 85 D3   
        txa                        ; E98D 8A      
        and #$0F                   ; E98E 29 0F   
        tax                        ; E990 AA      
        ldy $E93B,x                ; E991 BC 3B E9
        sty $D0                    ; E994 84 D0   
        eor #$0F                   ; E996 49 0F   
        tax                        ; E998 AA      
        ldy $E93C,x                ; E999 BC 3C E9
        iny                        ; E99C C8      
        sty $D2                    ; E99D 84 D2   
        ldy $E5                    ; E99F A4 E5   
        ldx #$00                   ; E9A1 A2 00   
        stx $EA                    ; E9A3 86 EA   
        lda ($1A,x)                ; E9A5 A1 1A   
LE9A7:
        sta $D1                    ; E9A7 85 D1   
        ldx #$80                   ; E9A9 A2 80   
        stx $D4                    ; E9AB 86 D4   
        stx $D5                    ; E9AD 86 D5   
        ldx $E7                    ; E9AF A6 E7   
LE9B1:
        lda $D4                    ; E9B1 A5 D4   
        sec                        ; E9B3 38      
        adc $D0                    ; E9B4 65 D0   
        sta $D4                    ; E9B6 85 D4   
        bcc LE9BE                  ; E9B8 90 04   
        jsr LE833                  ; E9BA 20 33 E8
        clc                        ; E9BD 18      
LE9BE:
        lda $D5                    ; E9BE A5 D5   
        adc $D2                    ; E9C0 65 D2   
        sta $D5                    ; E9C2 85 D5   
        bcc LE9C9                  ; E9C4 90 03   
        jsr LE834                  ; E9C6 20 34 E8
LE9C9:
        dex                        ; E9C9 CA      
        bne LE9B1                  ; E9CA D0 E5    ; laco (volta)
        lda $D1                    ; E9CC A5 D1   
        lsr a                      ; E9CE 4A      
        lsr a                      ; E9CF 4A      
        lsr a                      ; E9D0 4A      
        bne LE9A7                  ; E9D1 D0 D4    ; laco (volta)
        inc $1A                    ; E9D3 E6 1A   
        bne LE9D9                  ; E9D5 D0 02   
        inc $1B                    ; E9D7 E6 1B   
LE9D9:
        lda ($1A,x)                ; E9D9 A1 1A   
        bne LE9A7                  ; E9DB D0 CA    ; laco (volta)
        rts                        ; E9DD 60      
        stx $1A                    ; E9DE 86 1A   
        sty $1B                    ; E9E0 84 1B   
LE9E2:
        tax                        ; E9E2 AA      
        lsr a                      ; E9E3 4A      
        lsr a                      ; E9E4 4A      
        lsr a                      ; E9E5 4A      
        lsr a                      ; E9E6 4A      
        sta $D3                    ; E9E7 85 D3   
        txa                        ; E9E9 8A      
        and #$0F                   ; E9EA 29 0F   
        tax                        ; E9EC AA      
        ldy $E93B,x                ; E9ED BC 3B E9
        sty $D0                    ; E9F0 84 D0   
        eor #$0F                   ; E9F2 49 0F   
        tax                        ; E9F4 AA      
        ldy $E93C,x                ; E9F5 BC 3C E9
        iny                        ; E9F8 C8      
        sty $D2                    ; E9F9 84 D2   
        ldy $E5                    ; E9FB A4 E5   
        ldx #$00                   ; E9FD A2 00   
        stx $EA                    ; E9FF 86 EA   
        lda ($1A,x)                ; EA01 A1 1A   
LEA03:
        sta $D1                    ; EA03 85 D1   
        ldx #$80                   ; EA05 A2 80   
        stx $D4                    ; EA07 86 D4   
        stx $D5                    ; EA09 86 D5   
        ldx $E7                    ; EA0B A6 E7   
LEA0D:
        lda $D4                    ; EA0D A5 D4   
        sec                        ; EA0F 38      
        adc $D0                    ; EA10 65 D0   
        sta $D4                    ; EA12 85 D4   
        bcc LEA1A                  ; EA14 90 04   
        jsr LE81C                  ; EA16 20 1C E8
        clc                        ; EA19 18      
LEA1A:
        lda $D5                    ; EA1A A5 D5   
        adc $D2                    ; EA1C 65 D2   
        sta $D5                    ; EA1E 85 D5   
        bcc LEA25                  ; EA20 90 03   
        jsr LE81D                  ; EA22 20 1D E8
LEA25:
        dex                        ; EA25 CA      
        bne LEA0D                  ; EA26 D0 E5    ; laco (volta)
        lda $D1                    ; EA28 A5 D1   
        lsr a                      ; EA2A 4A      
        lsr a                      ; EA2B 4A      
        lsr a                      ; EA2C 4A      
        bne LEA03                  ; EA2D D0 D4    ; laco (volta)
        inc $1A                    ; EA2F E6 1A   
        bne LEA35                  ; EA31 D0 02   
        inc $1B                    ; EA33 E6 1B   
LEA35:
        lda ($1A,x)                ; EA35 A1 1A   
        bne LEA03                  ; EA37 D0 CA    ; laco (volta)
        rts                        ; EA39 60      
HFNS:
        jsr FRMNUM                 ; EA3A 20 8F D0
        jsr GETADR                 ; EA3D 20 6C DA
        ldy $51                    ; EA40 A4 51   
        ldx $50                    ; EA42 A6 50   
        cpy #$01                   ; EA44 C0 01   
        bcc LEA4E                  ; EA46 90 06   
        bne LEA67                  ; EA48 D0 1D   
        cpx #$18                   ; EA4A E0 18   
        bcs LEA67                  ; EA4C B0 19   
LEA4E:
        txa                        ; EA4E 8A      
        pha                        ; EA4F 48      
        tya                        ; EA50 98      
        pha                        ; EA51 48      
        lda #$2C                   ; EA52 A9 2C    ; ","
        jsr LD1E8                  ; EA54 20 E8 D1
        jsr GTBYT                  ; EA57 20 12 DA
        cpx #$C0                   ; EA5A E0 C0    ; "@" (c/ bit 7)
        bcs LEA67                  ; EA5C B0 09   
        stx $9D                    ; EA5E 86 9D   
        pla                        ; EA60 68      
        tay                        ; EA61 A8      
        pla                        ; EA62 68      
        tax                        ; EA63 AA      
        lda $9D                    ; EA64 A5 9D   
        rts                        ; EA66 60      
LEA67:
        jmp LE55A                  ; EA67 4C 5A E5
        cmp #$D0                   ; EA6A C9 D0    ; "P" (c/ bit 7)
        bne LEA71                  ; EA6C D0 03   
        jsr CHRGET                 ; EA6E 20 B1 00
LEA71:
        jsr GTBYT                  ; EA71 20 12 DA
        cpx #$08                   ; EA74 E0 08   
        bcs LEA67                  ; EA76 B0 EF    ; laco (volta)
        lda $FBAA,x                ; EA78 BD AA FB
        sta $E4                    ; EA7B 85 E4   
LEA7D:
        rts                        ; EA7D 60      
HPLOT:
        cmp #$C1                   ; EA7E C9 C1    ; "A" (c/ bit 7)
        beq LEA8F                  ; EA80 F0 0D   
        jsr HFNS                   ; EA82 20 3A EA
        jsr LE7D7                  ; EA85 20 D7 E7
LEA88:
        jsr CHRGOT                 ; EA88 20 B7 00
        cmp #$C1                   ; EA8B C9 C1    ; "A" (c/ bit 7)
        bne LEA7D                  ; EA8D D0 EE    ; laco (volta)
LEA8F:
        jsr LD1E8                  ; EA8F 20 E8 D1
        jsr HFNS                   ; EA92 20 3A EA
        sty $9D                    ; EA95 84 9D   
        tay                        ; EA97 A8      
        txa                        ; EA98 8A      
        ldx $9D                    ; EA99 A6 9D   
        jsr LE8BB                  ; EA9B 20 BB E8
        jmp LEA88                  ; EA9E 4C 88 EA
        jsr GTBYT                  ; EAA1 20 12 DA
        stx $F9                    ; EAA4 86 F9   
        rts                        ; EAA6 60      
        jsr GTBYT                  ; EAA7 20 12 DA
        stx $E7                    ; EAAA 86 E7   
        rts                        ; EAAC 60      
LEAAD:
        jsr GTBYT                  ; EAAD 20 12 DA
        lda $E8                    ; EAB0 A5 E8   
        sta $1A                    ; EAB2 85 1A   
        lda $E9                    ; EAB4 A5 E9   
        sta $1B                    ; EAB6 85 1B   
        txa                        ; EAB8 8A      
        ldx #$00                   ; EAB9 A2 00   
        cmp ($1A,x)                ; EABB C1 1A   
        beq LEAC1                  ; EABD F0 02   
        bcs LEA67                  ; EABF B0 A6    ; laco (volta)
LEAC1:
        asl a                      ; EAC1 0A      
        bcc LEAC7                  ; EAC2 90 03   
        inc $1B                    ; EAC4 E6 1B   
        clc                        ; EAC6 18      
LEAC7:
        tay                        ; EAC7 A8      
        lda ($1A),y                ; EAC8 B1 1A   
        adc $1A                    ; EACA 65 1A   
        tax                        ; EACC AA      
        iny                        ; EACD C8      
        lda ($1A),y                ; EACE B1 1A   
        adc $E9                    ; EAD0 65 E9   
        sta $1B                    ; EAD2 85 1B   
        stx $1A                    ; EAD4 86 1A   
        jsr CHRGOT                 ; EAD6 20 B7 00
        cmp #$C5                   ; EAD9 C9 C5    ; "E" (c/ bit 7)
        bne LEAE6                  ; EADB D0 09   
        jsr LD1E8                  ; EADD 20 E8 D1
        jsr HFNS                   ; EAE0 20 3A EA
        jsr HPOSN                  ; EAE3 20 90 E7
LEAE6:
        lda $F9                    ; EAE6 A5 F9   
        rts                        ; EAE8 60      
DRAW:
        jsr LEAAD                  ; EAE9 20 AD EA
        jmp LE986                  ; EAEC 4C 86 E9
XDRAW:
        jsr LEAAD                  ; EAEF 20 AD EA
        jmp LE9E2                  ; EAF2 4C E2 E9
SHLOAD:
        lda #$00                   ; EAF5 A9 00   
        sta $3D                    ; EAF7 85 3D   
        sta $3F                    ; EAF9 85 3F   
        ldy #$50                   ; EAFB A0 50    ; "P"
        sty $3C                    ; EAFD 84 3C   
        iny                        ; EAFF C8      
        sty $3E                    ; EB00 84 3E   
        jsr LFEFD                  ; EB02 20 FD FE
        clc                        ; EB05 18      
        lda MEMSIZ                 ; EB06 A5 73   
        tax                        ; EB08 AA      
        dex                        ; EB09 CA      
        stx $3E                    ; EB0A 86 3E   
        sbc $50                    ; EB0C E5 50   
        pha                        ; EB0E 48      
        lda $74                    ; EB0F A5 74   
        tay                        ; EB11 A8      
        inx                        ; EB12 E8      
        bne LEB16                  ; EB13 D0 01   
        dey                        ; EB15 88      
LEB16:
        sty $3F                    ; EB16 84 3F   
        sbc $51                    ; EB18 E5 51   
        cmp $6E                    ; EB1A C5 6E   
        bcc LEB20                  ; EB1C 90 02   
        bne LEB23                  ; EB1E D0 03   
LEB20:
        jmp LC6FF                  ; EB20 4C FF C6
LEB23:
        sta $74                    ; EB23 85 74   
        sta $70                    ; EB25 85 70   
        sta $3D                    ; EB27 85 3D   
        sta $E9                    ; EB29 85 E9   
        pla                        ; EB2B 68      
        sta $E8                    ; EB2C 85 E8   
        sta MEMSIZ                 ; EB2E 85 73   
        sta FRETOP                 ; EB30 85 6F   
        sta $3C                    ; EB32 85 3C   
        jsr LFCFA                  ; EB34 20 FA FC
        lda #$03                   ; EB37 A9 03   
        jmp LFF02                  ; EB39 4C 02 FF
LEB3C:
        clc                        ; EB3C 18      
        lda $9B                    ; EB3D A5 9B   
        adc $50                    ; EB3F 65 50   
        sta $3E                    ; EB41 85 3E   
        lda $9C                    ; EB43 A5 9C   
        adc $51                    ; EB45 65 51   
        sta $3F                    ; EB47 85 3F   
        ldy #$04                   ; EB49 A0 04   
        lda ($9B),y                ; EB4B B1 9B   
        jsr LD409                  ; EB4D 20 09 D4
        lda $94                    ; EB50 A5 94   
        sta $3C                    ; EB52 85 3C   
        lda $95                    ; EB54 A5 95   
        sta $3D                    ; EB56 85 3D   
        rts                        ; EB58 60      
GETARYPT:
        lda #$40                   ; EB59 A9 40    ; "@"
        sta $14                    ; EB5B 85 14   
        jsr PTRGET                 ; EB5D 20 03 D3
        lda #$00                   ; EB60 A9 00   
        sta $14                    ; EB62 85 14   
        jmp LCC15                  ; EB64 4C 15 CC
        jsr GTBYT                  ; EB67 20 12 DA
        dex                        ; EB6A CA      
        txa                        ; EB6B 8A      
LEB6C:
        cmp #$28                   ; EB6C C9 28    ; "("
        bcc LEB7A                  ; EB6E 90 0A   
        sbc #$28                   ; EB70 E9 28    ; "("
        pha                        ; EB72 48      
        jsr CRDO                   ; EB73 20 20 CE
        pla                        ; EB76 68      
        jmp LEB6C                  ; EB77 4C 6C EB
LEB7A:
        sta $24                    ; EB7A 85 24   
        rts                        ; EB7C 60      

; ............................................................................
; [DIF] MOTOR n
; Avalia um byte 0-3 e le $C052+n (n>=2 soma 2): liga/desliga motores A/B do cassete pelo 74LS259 (U36).
; ............................................................................
        jsr GTBYT                  ; EB7D 20 12 DA
        txa                        ; EB80 8A      
        cmp #$04                   ; EB81 C9 04   
        bcc LEB87                  ; EB83 90 02   
        bcs LEBF2                  ; EB85 B0 6B   
LEB87:
        cmp #$02                   ; EB87 C9 02   
        bcc LEB8D                  ; EB89 90 02   
        adc #$01                   ; EB8B 69 01   
LEB8D:
        tax                        ; EB8D AA      
        lda $C052,x                ; EB8E BD 52 C0 ; E/S $C052 (leitura): U36: bit 1 = motor A do cassete (C052 desliga / C053 liga)
        rts                        ; EB91 60      
        jsr CHRGOT                 ; EB92 20 B7 00
        cmp #$41                   ; EB95 C9 41    ; "A"
        bne LEB9E                  ; EB97 D0 05   
        inc $B8                    ; EB99 E6 B8   
        jmp LOAD                   ; EB9B 4C EE CB
LEB9E:
        jsr LEBEE                  ; EB9E 20 EE EB
        ldy $B8                    ; EBA1 A4 B8   
        jsr LEEEF                  ; EBA3 20 EF EE
        sty $B8                    ; EBA6 84 B8   
        jsr LEDAE                  ; EBA8 20 AE ED
        lda $0468                  ; EBAB AD 68 04
        ldy $0469                  ; EBAE AC 69 04
        sta TXTTAB                 ; EBB1 85 67   
        sty $68                    ; EBB3 84 68   
        lda $046A                  ; EBB5 AD 6A 04
        ldy $046B                  ; EBB8 AC 6B 04
        sta VARTAB                 ; EBBB 85 69   
        sty $6A                    ; EBBD 84 6A   
        sta PRGEND                 ; EBBF 85 AF   
        sty $B0                    ; EBC1 84 B0   
        rts                        ; EBC3 60      
        jsr CHRGOT                 ; EBC4 20 B7 00
        cmp #$41                   ; EBC7 C9 41    ; "A"
        bne LEBD0                  ; EBC9 D0 05   
        inc $B8                    ; EBCB E6 B8   
        jmp SAVE                   ; EBCD 4C D5 CB
LEBD0:
        jsr LEBEE                  ; EBD0 20 EE EB
        lda TXTTAB                 ; EBD3 A5 67   
        ldy $68                    ; EBD5 A4 68   
        sta $3C                    ; EBD7 85 3C   
        sty $3D                    ; EBD9 84 3D   
        lda PRGEND                 ; EBDB A5 AF   
        ldy $B0                    ; EBDD A4 B0   
        sta $3E                    ; EBDF 85 3E   
        sty $3F                    ; EBE1 84 3F   
        ldy $B8                    ; EBE3 A4 B8   
        jsr LEEEF                  ; EBE5 20 EF EE
        sty $B8                    ; EBE8 84 B8   
        jsr LEC9A                  ; EBEA 20 9A EC
        rts                        ; EBED 60      
LEBEE:
        cmp #$54                   ; EBEE C9 54    ; "T"
        beq LEBF5                  ; EBF0 F0 03   
LEBF2:
        jmp LD1F1                  ; EBF2 4C F1 D1
LEBF5:
        inc $B8                    ; EBF5 E6 B8   
        rts                        ; EBF7 60      
LEBF8:
        lda #$A0                   ; EBF8 A9 A0    ; " " (c/ bit 7)
        sta $48                    ; EBFA 85 48   
        lda $C055                  ; EBFC AD 55 C0 ; E/S $C055 (leitura): 
        rts                        ; EBFF 60      
LEC00:
        lda #$20                   ; EC00 A9 20    ; " "
        sta $48                    ; EC02 85 48   
        lda $C054                  ; EC04 AD 54 C0 ; E/S $C054 (leitura): U36: bit 2 = pagina de video (C054 pag.1 / C055 pag.2)
        rts                        ; EC07 60      
        .byte $FF,$FF                                 ; EC08 |..|
        sta $FB                    ; EC0A 85 FB   
        lda $47                    ; EC0C A5 47   
        beq LEC15                  ; EC0E F0 05   
        lda $FB                    ; EC10 A5 FB   
        jmp $0809                  ; EC12 4C 09 08
LEC15:
        lda $0452                  ; EC15 AD 52 04
        bne LEC3A                  ; EC18 D0 20   
        lda $49                    ; EC1A A5 49   
        bne LEC60                  ; EC1C D0 42   
        lda $FB                    ; EC1E A5 FB   
        bmi LEC60                  ; EC20 30 3E   
        jsr LF7EA                  ; EC22 20 EA F7
        bcs LEC2C                  ; EC25 B0 05   
        lda $FB                    ; EC27 A5 FB   
        jmp LF769                  ; EC29 4C 69 F7
LEC2C:
        lda $49                    ; EC2C A5 49   
        bne LEC48                  ; EC2E D0 18   
        lda $FB                    ; EC30 A5 FB   
        cmp #$34                   ; EC32 C9 34    ; "4"
        bcs LEC48                  ; EC34 B0 12   
        dex                        ; EC36 CA      
        jmp BELL                   ; EC37 4C 3A FF
LEC3A:
        lda $FB                    ; EC3A A5 FB   
        and #$7F                   ; EC3C 29 7F   
        sec                        ; EC3E 38      
        sbc #$40                   ; EC3F E9 40    ; "@"
        sta $FB                    ; EC41 85 FB   
        lda #$00                   ; EC43 A9 00   
        sta $0452                  ; EC45 8D 52 04
LEC48:
        lda $FB                    ; EC48 A5 FB   
        cmp #$8D                   ; EC4A C9 8D   
        bne LEC5B                  ; EC4C D0 0D   
        lda $0482                  ; EC4E AD 82 04
        beq LEC5B                  ; EC51 F0 08   
        jsr LFC62                  ; EC53 20 62 FC
        lda #$00                   ; EC56 A9 00   
        sta $0482                  ; EC58 8D 82 04
LEC5B:
        lda $FB                    ; EC5B A5 FB   
        jmp LF1A9                  ; EC5D 4C A9 F1
LEC60:
        lda $FB                    ; EC60 A5 FB   
        cmp #$82                   ; EC62 C9 82   
        beq LEC70                  ; EC64 F0 0A   
        cmp #$F2                   ; EC66 C9 F2    ; "r" (c/ bit 7)
        bne LEC2C                  ; EC68 D0 C2    ; laco (volta)
        lda #$01                   ; EC6A A9 01   
        sta $0452                  ; EC6C 8D 52 04
        rts                        ; EC6F 60      
LEC70:
        lda #$01                   ; EC70 A9 01   
        eor $49                    ; EC72 45 49   
        sta $49                    ; EC74 85 49   
        jmp LEC2C                  ; EC76 4C 2C EC
LEC79:
        ldx #$FF                   ; EC79 A2 FF   
        stx $C088                  ; EC7B 8E 88 C0 ; E/S $C088 (escrita): expansao interna de 64/128K (TK2000 II): registradores de estado e banco
        inx                        ; EC7E E8      
        txa                        ; EC7F 8A      
        sta $46                    ; EC80 85 46   
        sta $47                    ; EC82 85 47   
        sta $49                    ; EC84 85 49   
        jsr LF10C                  ; EC86 20 0C F1
        rts                        ; EC89 60      
LEC8A:
        lda $0441                  ; EC8A AD 41 04
        beq LEC92                  ; EC8D F0 03   
        jmp LF1CA                  ; EC8F 4C CA F1
LEC92:
        ldy #$01                   ; EC92 A0 01   
        sty $0442                  ; EC94 8C 42 04
        jmp LF1C2                  ; EC97 4C C2 F1
LEC9A:
        jsr LED9F                  ; EC9A 20 9F ED
        sec                        ; EC9D 38      
        lda $3F                    ; EC9E A5 3F   
        sbc $3D                    ; ECA0 E5 3D   
        sta $0466                  ; ECA2 8D 66 04
        lda $3E                    ; ECA5 A5 3E   
        sbc $3C                    ; ECA7 E5 3C   
        bcc LECAE                  ; ECA9 90 03   
        inc $0466                  ; ECAB EE 66 04
LECAE:
        ldx #$00                   ; ECAE A2 00   
        stx $0450                  ; ECB0 8E 50 04
        dex                        ; ECB3 CA      
        stx $0467                  ; ECB4 8E 67 04
        stx $0451                  ; ECB7 8E 51 04
        lda #$24                   ; ECBA A9 24    ; "$"
LECBC:
        ldy #$2D                   ; ECBC A0 2D    ; "-"
        jsr LFCDB                  ; ECBE 20 DB FC
        bne LECBC                  ; ECC1 D0 F9    ; laco (volta)
        adc #$FE                   ; ECC3 69 FE    ; "~" (c/ bit 7)
        bcs LECBC                  ; ECC5 B0 F5    ; laco (volta)
LECC7:
        jsr LED19                  ; ECC7 20 19 ED
        lda #$40                   ; ECCA A9 40    ; "@"
LECCC:
        ldy #$50                   ; ECCC A0 50    ; "P"
        jsr LFCDB                  ; ECCE 20 DB FC
        adc #$FE                   ; ECD1 69 FE    ; "~" (c/ bit 7)
        bcs LECCC                  ; ECD3 B0 F7    ; laco (volta)
        ldy #$21                   ; ECD5 A0 21    ; "!"
        jsr LFCD6                  ; ECD7 20 D6 FC
        inc $0467                  ; ECDA EE 67 04
        lda $0467                  ; ECDD AD 67 04
        sta $0453                  ; ECE0 8D 53 04
        lda #$FF                   ; ECE3 A9 FF   
        ldy #$22                   ; ECE5 A0 22    ; """
        jsr LED2A                  ; ECE7 20 2A ED
        pha                        ; ECEA 48      
        jsr LED3D                  ; ECEB 20 3D ED
        pla                        ; ECEE 68      
        jsr LED2A                  ; ECEF 20 2A ED
        ldy #$21                   ; ECF2 A0 21    ; "!"
        jsr LFEED                  ; ECF4 20 ED FE
        lda $0467                  ; ECF7 AD 67 04
        beq LECC7                  ; ECFA F0 CB    ; laco (volta)
        lda $3C                    ; ECFC A5 3C   
        sta $0470                  ; ECFE 8D 70 04
        lda $3D                    ; ED01 A5 3D   
        sta $0471                  ; ED03 8D 71 04
        lda $0450                  ; ED06 AD 50 04
        bne LED0D                  ; ED09 D0 02   
        beq LECC7                  ; ED0B F0 BA    ; laco (volta)
LED0D:
        ldx #$03                   ; ED0D A2 03   
        ldy #$00                   ; ED0F A0 00   
        jsr LFAF3                  ; ED11 20 F3 FA
        lda #$87                   ; ED14 A9 87   
        jmp LFBD9                  ; ED16 4C D9 FB
LED19:
        lda #$60                   ; ED19 A9 60    ; "`"
        sta $3C                    ; ED1B 85 3C   
        lda #$04                   ; ED1D A9 04   
        sta $3D                    ; ED1F 85 3D   
        lda #$67                   ; ED21 A9 67    ; "g"
        sta $3E                    ; ED23 85 3E   
        lda #$04                   ; ED25 A9 04   
        sta $3F                    ; ED27 85 3F   
        rts                        ; ED29 60      
LED2A:
        ldx #$00                   ; ED2A A2 00   
        eor ($3C,x)                ; ED2C 41 3C   
        pha                        ; ED2E 48      
        lda ($3C,x)                ; ED2F A1 3C   
        jsr LFEED                  ; ED31 20 ED FE
        jsr LFCBA                  ; ED34 20 BA FC
        ldy #$1D                   ; ED37 A0 1D   
        pla                        ; ED39 68      
        bcc LED2A                  ; ED3A 90 EE    ; laco (volta)
        rts                        ; ED3C 60      
LED3D:
        clc                        ; ED3D 18      
        lda $0453                  ; ED3E AD 53 04
        bne LED51                  ; ED41 D0 0E   
        lda #$6B                   ; ED43 A9 6B    ; "k"
        sta $3E                    ; ED45 85 3E   
        ldy #$1F                   ; ED47 A0 1F   
        lda $0451                  ; ED49 AD 51 04
        bne LED50                  ; ED4C D0 02   
        ldy #$35                   ; ED4E A0 35    ; "5"
LED50:
        rts                        ; ED50 60      
LED51:
        ldy #$1A                   ; ED51 A0 1A   
        lda $0451                  ; ED53 AD 51 04
        bne LED5A                  ; ED56 D0 02   
        ldy #$33                   ; ED58 A0 33    ; "3"
LED5A:
        lda $0470                  ; ED5A AD 70 04
        sta $3C                    ; ED5D 85 3C   
        adc #$FF                   ; ED5F 69 FF   
        sta $3E                    ; ED61 85 3E   
        lda $0471                  ; ED63 AD 71 04
        sta $3D                    ; ED66 85 3D   
        adc #$00                   ; ED68 69 00   
        sta $3F                    ; ED6A 85 3F   
        cmp $0473                  ; ED6C CD 73 04
        beq LED8C                  ; ED6F F0 1B   
        bcc LED9E                  ; ED71 90 2B   
LED73:
        ldy #$0F                   ; ED73 A0 0F   
        lda $0451                  ; ED75 AD 51 04
        bne LED7C                  ; ED78 D0 02   
        ldy #$31                   ; ED7A A0 31    ; "1"
LED7C:
        lda $0473                  ; ED7C AD 73 04
        sta $3F                    ; ED7F 85 3F   
        lda $0472                  ; ED81 AD 72 04
        sta $3E                    ; ED84 85 3E   
        lda #$01                   ; ED86 A9 01   
        sta $0450                  ; ED88 8D 50 04
        rts                        ; ED8B 60      
LED8C:
        ldy #$10                   ; ED8C A0 10   
        lda $0451                  ; ED8E AD 51 04
        bne LED95                  ; ED91 D0 02   
        ldy #$32                   ; ED93 A0 32    ; "2"
LED95:
        lda $0472                  ; ED95 AD 72 04
        cmp $3E                    ; ED98 C5 3E   
        bcc LED73                  ; ED9A 90 D7    ; laco (volta)
        beq LED73                  ; ED9C F0 D5    ; laco (volta)
LED9E:
        rts                        ; ED9E 60      
LED9F:
        ldy #$03                   ; ED9F A0 03   
LEDA1:
        lda a:$003C,y              ; EDA1 B9 3C 00
        sta $0470,y                ; EDA4 99 70 04
        sta $0468,y                ; EDA7 99 68 04
        dey                        ; EDAA 88      
        bpl LEDA1                  ; EDAB 10 F4    ; laco (volta)
        rts                        ; EDAD 60      
LEDAE:
        ldy #$05                   ; EDAE A0 05   
LEDB0:
        lda $0460,y                ; EDB0 B9 60 04
        sta $0474,y                ; EDB3 99 74 04
        dey                        ; EDB6 88      
        bpl LEDB0                  ; EDB7 10 F7    ; laco (volta)
        iny                        ; EDB9 C8      
        sty $0450                  ; EDBA 8C 50 04
        sty $0453                  ; EDBD 8C 53 04
        sty $0451                  ; EDC0 8C 51 04
LEDC3:
        ldx #$FF                   ; EDC3 A2 FF   
        stx $2E                    ; EDC5 86 2E   
        jsr LED19                  ; EDC7 20 19 ED
LEDCA:
        ldx #$10                   ; EDCA A2 10   
LEDCC:
        ldy #$25                   ; EDCC A0 25    ; "%"
        jsr LFCFD                  ; EDCE 20 FD FC
        bcc LEDCA                  ; EDD1 90 F7    ; laco (volta)
        dex                        ; EDD3 CA      
        bne LEDCC                  ; EDD4 D0 F6    ; laco (volta)
        jsr LEE31                  ; EDD6 20 31 EE
        jsr LFCFA                  ; EDD9 20 FA FC
LEDDC:
        ldy #$24                   ; EDDC A0 24    ; "$"
        jsr LFCFD                  ; EDDE 20 FD FC
        bcs LEDDC                  ; EDE1 B0 F9    ; laco (volta)
        jsr LFCFD                  ; EDE3 20 FD FC
        ldy #$3A                   ; EDE6 A0 3A    ; ":"
        jsr LEE20                  ; EDE8 20 20 EE
        jsr LED3D                  ; EDEB 20 3D ED
        jsr LEE20                  ; EDEE 20 20 EE
        lda $0453                  ; EDF1 AD 53 04
        beq LEDC3                  ; EDF4 F0 CD    ; laco (volta)
        ldy #$34                   ; EDF6 A0 34    ; "4"
        jsr LFCEC                  ; EDF8 20 EC FC
        cmp $2E                    ; EDFB C5 2E   
        beq LEE07                  ; EDFD F0 08   
        lda #$A0                   ; EDFF A9 A0    ; " " (c/ bit 7)
        jsr COUT                   ; EE01 20 ED FD
        jmp PRERR                  ; EE04 4C 2D FF
LEE07:
        lda $3C                    ; EE07 A5 3C   
        sta $0470                  ; EE09 8D 70 04
        lda $3D                    ; EE0C A5 3D   
        sta $0471                  ; EE0E 8D 71 04
        lda $0450                  ; EE11 AD 50 04
        beq LEDC3                  ; EE14 F0 AD    ; laco (volta)
        jsr LEE31                  ; EE16 20 31 EE
        lda #$14                   ; EE19 A9 14   
        sta $24                    ; EE1B 85 24   
        jmp LED0D                  ; EE1D 4C 0D ED
LEE20:
        jsr LFCEC                  ; EE20 20 EC FC
        sta ($3C,x)                ; EE23 81 3C   
        eor $2E                    ; EE25 45 2E   
        sta $2E                    ; EE27 85 2E   
        jsr LFCBA                  ; EE29 20 BA FC
        ldy #$35                   ; EE2C A0 35    ; "5"
        bcc LEE20                  ; EE2E 90 F0    ; laco (volta)
        rts                        ; EE30 60      
LEE31:
        lda #$17                   ; EE31 A9 17   
        sta $25                    ; EE33 85 25   
        ldy #$01                   ; EE35 A0 01   
        sty $24                    ; EE37 84 24   
        dey                        ; EE39 88      
LEE3A:
        lda $0460,y                ; EE3A B9 60 04
        jsr COUT                   ; EE3D 20 ED FD
        iny                        ; EE40 C8      
        cpy #$06                   ; EE41 C0 06   
        bne LEE3A                  ; EE43 D0 F5    ; laco (volta)
LEE45:
        lda #$A0                   ; EE45 A9 A0    ; " " (c/ bit 7)
        jsr COUT                   ; EE47 20 ED FD
        lda $0460,y                ; EE4A B9 60 04
        jsr PRBYTE                 ; EE4D 20 DA FD
        iny                        ; EE50 C8      
        cpy #$08                   ; EE51 C0 08   
        bne LEE45                  ; EE53 D0 F0    ; laco (volta)
        lda $0467                  ; EE55 AD 67 04
        bne LEE87                  ; EE58 D0 2D   
        lda $0474                  ; EE5A AD 74 04
        cmp #$A0                   ; EE5D C9 A0    ; " " (c/ bit 7)
        beq LEE70                  ; EE5F F0 0F   
        ldy #$00                   ; EE61 A0 00   
LEE63:
        lda $0474,y                ; EE63 B9 74 04
        cmp $0460,y                ; EE66 D9 60 04
        bne LEE87                  ; EE69 D0 1C   
        iny                        ; EE6B C8      
        cpy #$06                   ; EE6C C0 06   
        bne LEE63                  ; EE6E D0 F3    ; laco (volta)
LEE70:
        lda #$01                   ; EE70 A9 01   
        sta $0453                  ; EE72 8D 53 04
        ldx #$05                   ; EE75 A2 05   
        ldy #$03                   ; EE77 A0 03   
        jsr LFAF3                  ; EE79 20 F3 FA
        ldy #$03                   ; EE7C A0 03   
LEE7E:
        lda $0468,y                ; EE7E B9 68 04
        sta $0470,y                ; EE81 99 70 04
        dey                        ; EE84 88      
        bpl LEE7E                  ; EE85 10 F7    ; laco (volta)
LEE87:
        rts                        ; EE87 60      
LEE88:
        sty $FB                    ; EE88 84 FB   
        ldy $34                    ; EE8A A4 34   
        inc $34                    ; EE8C E6 34   
        cmp #$06                   ; EE8E C9 06   
        beq LEE9E                  ; EE90 F0 0C   
        cmp #$EB                   ; EE92 C9 EB    ; "k" (c/ bit 7)
        beq LEEC7                  ; EE94 F0 31   
        cmp #$F0                   ; EE96 C9 F0    ; "p" (c/ bit 7)
        beq LEEB9                  ; EE98 F0 1F   
        dec $34                    ; EE9A C6 34   
        bne LEEDE                  ; EE9C D0 40   
LEE9E:
        lda BUFIN,y                ; EE9E B9 00 02
        cmp #$C1                   ; EEA1 C9 C1    ; "A" (c/ bit 7)
        bne LEEAB                  ; EEA3 D0 06   
        jsr LEC00                  ; EEA5 20 00 EC
        jmp LEEE7                  ; EEA8 4C E7 EE
LEEAB:
        cmp #$D0                   ; EEAB C9 D0    ; "P" (c/ bit 7)
        beq LEEB3                  ; EEAD F0 04   
        dec $34                    ; EEAF C6 34   
        bne LEEDE                  ; EEB1 D0 2B   
LEEB3:
        jsr LEBF8                  ; EEB3 20 F8 EB
        jmp LEEE7                  ; EEB6 4C E7 EE
LEEB9:
        lda BUFIN,y                ; EEB9 B9 00 02
        cmp #$C1                   ; EEBC C9 C1    ; "A" (c/ bit 7)
        beq LEEDE                  ; EEBE F0 1E   
        jsr LEEEF                  ; EEC0 20 EF EE
        ldx #$01                   ; EEC3 A2 01   
        bne LEED3                  ; EEC5 D0 0C   
LEEC7:
        lda BUFIN,y                ; EEC7 B9 00 02
        cmp #$C1                   ; EECA C9 C1    ; "A" (c/ bit 7)
        beq LEEDE                  ; EECC F0 10   
        jsr LEEEF                  ; EECE 20 EF EE
        ldx #$03                   ; EED1 A2 03   
LEED3:
        lda $FDFB,x                ; EED3 BD FB FD
        pha                        ; EED6 48      
        dex                        ; EED7 CA      
        lda $FDFB,x                ; EED8 BD FB FD
        pha                        ; EEDB 48      
        bne LEEE7                  ; EEDC D0 09   
LEEDE:
        ldy $FB                    ; EEDE A4 FB   
        lda #$FE                   ; EEE0 A9 FE    ; "~" (c/ bit 7)
        pha                        ; EEE2 48      
        lda $FFE1,y                ; EEE3 B9 E1 FF
        pha                        ; EEE6 48      
LEEE7:
        lda $31                    ; EEE7 A5 31   
LEEE9:
        ldy #$00                   ; EEE9 A0 00   
        sty $31                    ; EEEB 84 31   
        rts                        ; EEED 60      
LEEEE:
        iny                        ; EEEE C8      
LEEEF:
        lda BUFIN,y                ; EEEF B9 00 02
        ora #$80                   ; EEF2 09 80   
        cmp #$A0                   ; EEF4 C9 A0    ; " " (c/ bit 7)
        beq LEEEE                  ; EEF6 F0 F6    ; laco (volta)
        cmp #$A2                   ; EEF8 C9 A2    ; """ (c/ bit 7)
        bne LEEFD                  ; EEFA D0 01   
        iny                        ; EEFC C8      
LEEFD:
        ldx #$00                   ; EEFD A2 00   
LEEFF:
        cpx #$07                   ; EEFF E0 07   
        beq LEF1C                  ; EF01 F0 19   
        lda BUFIN,y                ; EF03 B9 00 02
        ora #$80                   ; EF06 09 80   
        cmp #$8D                   ; EF08 C9 8D   
        beq LEF1C                  ; EF0A F0 10   
        cmp #$80                   ; EF0C C9 80   
        beq LEF1C                  ; EF0E F0 0C   
        cmp #$A2                   ; EF10 C9 A2    ; """ (c/ bit 7)
        beq LEF1B                  ; EF12 F0 07   
        sta $0460,x                ; EF14 9D 60 04
        inx                        ; EF17 E8      
        iny                        ; EF18 C8      
        bne LEEFF                  ; EF19 D0 E4    ; laco (volta)
LEF1B:
        iny                        ; EF1B C8      
LEF1C:
        cpx #$08                   ; EF1C E0 08   
        beq LEF28                  ; EF1E F0 08   
        lda #$A0                   ; EF20 A9 A0    ; " " (c/ bit 7)
        sta $0460,x                ; EF22 9D 60 04
        inx                        ; EF25 E8      
        bne LEF1C                  ; EF26 D0 F4    ; laco (volta)
LEF28:
        sty $34                    ; EF28 84 34   
        rts                        ; EF2A 60      
LEF2B:
        jsr LF87F                  ; EF2B 20 7F F8
        tax                        ; EF2E AA      
        lda $F470,x                ; EF2F BD 70 F4
        rts                        ; EF32 60      
LEF33:
        lda $C059                  ; EF33 AD 59 C0 ; E/S $C059 (leitura): 
        lda $C051                  ; EF36 AD 51 C0 ; E/S $C051 (leitura): 
        lda #$20                   ; EF39 A9 20    ; " "
        sta $48                    ; EF3B 85 48   
        lda #$05                   ; EF3D A9 05   
        sta $C088                  ; EF3F 8D 88 C0 ; E/S $C088 (escrita): expansao interna de 64/128K (TK2000 II): registradores de estado e banco
        ldy #$20                   ; EF42 A0 20    ; " "
LEF44:
        dey                        ; EF44 88      
        bne LEF44                  ; EF45 D0 FD    ; laco (volta)
        ldx #$10                   ; EF47 A2 10   
LEF49:
        dex                        ; EF49 CA      
        beq LEF57                  ; EF4A F0 0B   
        lda $C080                  ; EF4C AD 80 C0 ; E/S $C080 (leitura): expansao interna de 64/128K (TK2000 II): registradores de estado e banco
        cmp #$05                   ; EF4F C9 05   
        bne LEF49                  ; EF51 D0 F6    ; laco (volta)
        lda #$01                   ; EF53 A9 01   
        bne LEF59                  ; EF55 D0 02   
LEF57:
        lda #$00                   ; EF57 A9 00   
LEF59:
        sta $47                    ; EF59 85 47   
        lda #$FF                   ; EF5B A9 FF   
        sta $C088                  ; EF5D 8D 88 C0 ; E/S $C088 (escrita): expansao interna de 64/128K (TK2000 II): registradores de estado e banco
        lda #$00                   ; EF60 A9 00   
        sta $9FF0                  ; EF62 8D F0 9F
        lda $9FF0                  ; EF65 AD F0 9F
        beq LEF77                  ; EF68 F0 0D   
        lda $9FF1                  ; EF6A AD F1 9F
        sta $D6                    ; EF6D 85 D6   
        lda $9FF2                  ; EF6F AD F2 9F
        sta $D7                    ; EF72 85 D7   
        lda $9FF0                  ; EF74 AD F0 9F
LEF77:
        sta $0435                  ; EF77 8D 35 04
        jsr LC2A8                  ; EF7A 20 A8 C2
        rts                        ; EF7D 60      
LEF7E:
        php                        ; EF7E 08      
        pha                        ; EF7F 48      
        cmp #$90                   ; EF80 C9 90   
        beq LEF96                  ; EF82 F0 12   
LEF84:
        lda $47                    ; EF84 A5 47   
        bne LEF91                  ; EF86 D0 09   
        pla                        ; EF88 68      
        plp                        ; EF89 28      
        sta BUFIN,x                ; EF8A 9D 00 02
        inx                        ; EF8D E8      
        jmp LFD54                  ; EF8E 4C 54 FD
LEF91:
        pla                        ; EF91 68      
        plp                        ; EF92 28      
        jmp $0806                  ; EF93 4C 06 08
LEF96:
        lda $0441                  ; EF96 AD 41 04
        cmp #$02                   ; EF99 C9 02   
        beq LEF84                  ; EF9B F0 E7    ; laco (volta)
        pla                        ; EF9D 68      
        plp                        ; EF9E 28      
        jmp LFD54                  ; EF9F 4C 54 FD
LEFA2:
        php                        ; EFA2 08      
        pha                        ; EFA3 48      
        lda $47                    ; EFA4 A5 47   
        bne LEFAD                  ; EFA6 D0 05   
        pla                        ; EFA8 68      
        plp                        ; EFA9 28      
        jmp LFD82                  ; EFAA 4C 82 FD
LEFAD:
        pla                        ; EFAD 68      
        plp                        ; EFAE 28      
        jmp $080F                  ; EFAF 4C 0F 08
LEFB2:
        php                        ; EFB2 08      
        pha                        ; EFB3 48      
        lda $0486                  ; EFB4 AD 86 04
        cmp #$02                   ; EFB7 C9 02   
        bne LEFC0                  ; EFB9 D0 05   
        pla                        ; EFBB 68      
        plp                        ; EFBC 28      
        jmp LF0DE                  ; EFBD 4C DE F0
LEFC0:
        pla                        ; EFC0 68      
        plp                        ; EFC1 28      
        stx $048D                  ; EFC2 8E 8D 04
        jmp LF0C0                  ; EFC5 4C C0 F0
LEFC8:
        lda $26                    ; EFC8 A5 26   
LEFCA:
        sta $26                    ; EFCA 85 26   
        sty $27                    ; EFCC 84 27   
        txa                        ; EFCE 8A      
        pha                        ; EFCF 48      
        tya                        ; EFD0 98      
        pha                        ; EFD1 48      
        lda $30                    ; EFD2 A5 30   
        and #$07                   ; EFD4 29 07   
        tax                        ; EFD6 AA      
        lda $27                    ; EFD7 A5 27   
        lsr a                      ; EFD9 4A      
        lda $FBAA,x                ; EFDA BD AA FB
        bcc LEFEF                  ; EFDD 90 10   
        eor #$7F                   ; EFDF 49 7F   
        sta $4F                    ; EFE1 85 4F   
        and #$7F                   ; EFE3 29 7F   
        cmp #$00                   ; EFE5 C9 00   
        beq LEFED                  ; EFE7 F0 04   
        cmp #$7F                   ; EFE9 C9 7F   
        bne LEFF1                  ; EFEB D0 04   
LEFED:
        eor #$7F                   ; EFED 49 7F   
LEFEF:
        sta $4F                    ; EFEF 85 4F   
LEFF1:
        lda $26                    ; EFF1 A5 26   
        jsr LF803                  ; EFF3 20 03 F8
        clc                        ; EFF6 18      
        lda $08                    ; EFF7 A5 08   
        adc $27                    ; EFF9 65 27   
        sta $08                    ; EFFB 85 08   
        ldy #$00                   ; EFFD A0 00   
        ldx #$04                   ; EFFF A2 04   
LF001:
        lda $4F                    ; F001 A5 4F   
        sta ($08),y                ; F003 91 08   
        clc                        ; F005 18      
        lda $09                    ; F006 A5 09   
        adc #$04                   ; F008 69 04   
        sta $09                    ; F00A 85 09   
        dex                        ; F00C CA      
        bne LF001                  ; F00D D0 F2    ; laco (volta)
        pla                        ; F00F 68      
        tay                        ; F010 A8      
        pla                        ; F011 68      
        tax                        ; F012 AA      
        rts                        ; F013 60      
LF014:
        lda #$80                   ; F014 A9 80   
        sta $048D                  ; F016 8D 8D 04
        bne LF020                  ; F019 D0 05   
LF01B:
        lda #$00                   ; F01B A9 00   
        sta $048D                  ; F01D 8D 8D 04
LF020:
        tya                        ; F020 98      
        pha                        ; F021 48      
LF022:
        ldy #$05                   ; F022 A0 05   
LF024:
        lda #$02                   ; F024 A9 02   
        jsr WAIT                   ; F026 20 A8 FC
        jsr SCAN1                  ; F029 20 43 F0
        inc $4E                    ; F02C E6 4E   
        bne LF032                  ; F02E D0 02   
        inc $4F                    ; F030 E6 4F   
LF032:
        bit $048D                  ; F032 2C 8D 04
        bmi LF03B                  ; F035 30 04   
        bcs LF022                  ; F037 B0 E9    ; laco (volta)
        bcc LF03D                  ; F039 90 02   
LF03B:
        bcc LF022                  ; F03B 90 E5    ; laco (volta)
LF03D:
        dey                        ; F03D 88      
        bne LF024                  ; F03E D0 E4    ; laco (volta)
        pla                        ; F040 68      
        tay                        ; F041 A8      
        rts                        ; F042 60      
SCAN1:
        sta $C05E                  ; F043 8D 5E C0 ; E/S $C05E (escrita): controle do teclado
        txa                        ; F046 8A      
        pha                        ; F047 48      
        tya                        ; F048 98      
        pha                        ; F049 48      
        lda #$00                   ; F04A A9 00   
        sta $27                    ; F04C 85 27   
        lda #$01                   ; F04E A9 01   
        sta $26                    ; F050 85 26   
        ldx #$08                   ; F052 A2 08   
LF054:
        lda $26                    ; F054 A5 26   
        sta LC000                  ; F056 8D 00 C0 ; E/S $C000 (escrita): teclado: porta de SAIDA (varredura da matriz) / dados da impressora
        lda $C010                  ; F059 AD 10 C0 ; E/S $C010 (leitura): porta de ENTRADA: teclas, ocupado da impressora, entrada do cassete
        ldy #$06                   ; F05C A0 06   
LF05E:
        ror a                      ; F05E 6A      
        bcc LF064                  ; F05F 90 03   
        jsr LF081                  ; F061 20 81 F0
LF064:
        inc $27                    ; F064 E6 27   
        dey                        ; F066 88      
        bne LF05E                  ; F067 D0 F5    ; laco (volta)
        clc                        ; F069 18      
        rol $26                    ; F06A 26 26   
        dex                        ; F06C CA      
        bne LF054                  ; F06D D0 E5    ; laco (volta)
        clc                        ; F06F 18      
LF070:
        pla                        ; F070 68      
        tay                        ; F071 A8      
        pla                        ; F072 68      
        tax                        ; F073 AA      
        lda #$00                   ; F074 A9 00   
        sta LC000                  ; F076 8D 00 C0 ; E/S $C000 (escrita): teclado: porta de SAIDA (varredura da matriz) / dados da impressora
        bcc LF07E                  ; F079 90 03   
        jsr LFB05                  ; F07B 20 05 FB
LF07E:
        rts                        ; F07E 60      
LF07F:
        pla                        ; F07F 68      
        rts                        ; F080 60      
LF081:
        pha                        ; F081 48      
        lda $27                    ; F082 A5 27   
        beq LF07F                  ; F084 F0 F9    ; laco (volta)
        pla                        ; F086 68      
        lda #$00                   ; F087 A9 00   
        sta LC000                  ; F089 8D 00 C0 ; E/S $C000 (escrita): teclado: porta de SAIDA (varredura da matriz) / dados da impressora
        lda #$01                   ; F08C A9 01   
        sta LC000                  ; F08E 8D 00 C0 ; E/S $C000 (escrita): teclado: porta de SAIDA (varredura da matriz) / dados da impressora
        lda $C010                  ; F091 AD 10 C0 ; E/S $C010 (leitura): porta de ENTRADA: teclas, ocupado da impressora, entrada do cassete
        ror a                      ; F094 6A      
        bcc LF09D                  ; F095 90 06   
        lda $27                    ; F097 A5 27   
        ora #$80                   ; F099 09 80   
        sta $27                    ; F09B 85 27   
LF09D:
        lda #$00                   ; F09D A9 00   
        sta LC000                  ; F09F 8D 00 C0 ; E/S $C000 (escrita): teclado: porta de SAIDA (varredura da matriz) / dados da impressora
        sta $C05F                  ; F0A2 8D 5F C0 ; E/S $C05F (escrita): 
        lda $C010                  ; F0A5 AD 10 C0 ; E/S $C010 (leitura): porta de ENTRADA: teclas, ocupado da impressora, entrada do cassete
        ror a                      ; F0A8 6A      
        bcc LF0B1                  ; F0A9 90 06   
        lda $27                    ; F0AB A5 27   
        ora #$40                   ; F0AD 09 40    ; "@"
        sta $27                    ; F0AF 85 27   
LF0B1:
        pla                        ; F0B1 68      
        pla                        ; F0B2 68      
        sec                        ; F0B3 38      
        bcs LF070                  ; F0B4 B0 BA    ; laco (volta)
LF0B6:
        sty $24                    ; F0B6 84 24   
LF0B8:
        pha                        ; F0B8 48      
        cmp #$8D                   ; F0B9 C9 8D   
        beq LF10A                  ; F0BB F0 4D   
        jmp LEFB2                  ; F0BD 4C B2 EF
LF0C0:
        ldx #$F2                   ; F0C0 A2 F2    ; "r" (c/ bit 7)
        stx $07                    ; F0C2 86 07   
        cmp #$80                   ; F0C4 C9 80   
        bcs LF0CE                  ; F0C6 B0 06   
        sbc #$00                   ; F0C8 E9 00   
        ldx #$F4                   ; F0CA A2 F4    ; "t" (c/ bit 7)
        stx $07                    ; F0CC 86 07   
LF0CE:
        ldx $048D                  ; F0CE AE 8D 04
        and #$3F                   ; F0D1 29 3F    ; "?"
        asl a                      ; F0D3 0A      
        asl a                      ; F0D4 0A      
        asl a                      ; F0D5 0A      
        sta $06                    ; F0D6 85 06   
        lda $07                    ; F0D8 A5 07   
        adc #$00                   ; F0DA 69 00   
        sta $07                    ; F0DC 85 07   
LF0DE:
        jsr LFBF3                  ; F0DE 20 F3 FB
        txa                        ; F0E1 8A      
        pha                        ; F0E2 48      
        tya                        ; F0E3 98      
        pha                        ; F0E4 48      
        ldx #$08                   ; F0E5 A2 08   
        ldy #$00                   ; F0E7 A0 00   
LF0E9:
        jsr LFC73                  ; F0E9 20 73 FC
        clc                        ; F0EC 18      
        lda $08                    ; F0ED A5 08   
        adc $24                    ; F0EF 65 24   
        sta $08                    ; F0F1 85 08   
        lda $09                    ; F0F3 A5 09   
        adc #$00                   ; F0F5 69 00   
        sta $09                    ; F0F7 85 09   
        lda ($06),y                ; F0F9 B1 06   
        eor $32                    ; F0FB 45 32   
        sta ($08),y                ; F0FD 91 08   
        inc $E3                    ; F0FF E6 E3   
        inc $06                    ; F101 E6 06   
        dex                        ; F103 CA      
        bne LF0E9                  ; F104 D0 E3    ; laco (volta)
        pla                        ; F106 68      
        tay                        ; F107 A8      
        pla                        ; F108 68      
        tax                        ; F109 AA      
LF10A:
        pla                        ; F10A 68      
        rts                        ; F10B 60      
LF10C:
        sta $0400,x                ; F10C 9D 00 04
        inx                        ; F10F E8      
        bne LF10C                  ; F110 D0 FA    ; laco (volta)
        lda #$20                   ; F112 A9 20    ; " "
        sta $48                    ; F114 85 48   
        rts                        ; F116 60      
LF117:
        lda $0482                  ; F117 AD 82 04
        bne LF12A                  ; F11A D0 0E   
        lda $0441                  ; F11C AD 41 04
        beq LF127                  ; F11F F0 06   
        tay                        ; F121 A8      
        ldx $25                    ; F122 A6 25   
        jsr LC200                  ; F124 20 00 C2
LF127:
        jmp LFC62                  ; F127 4C 62 FC
LF12A:
        lda $46                    ; F12A A5 46   
        cmp #$03                   ; F12C C9 03   
        beq LF133                  ; F12E F0 03   
        jmp $0815                  ; F130 4C 15 08
LF133:
        jmp $9006                  ; F133 4C 06 90
LF136:
        lda $24                    ; F136 A5 24   
        pha                        ; F138 48      
        lda $22                    ; F139 A5 22   
        sta $06                    ; F13B 85 06   
        inc $06                    ; F13D E6 06   
        jsr LFBF5                  ; F13F 20 F5 FB
        jsr LFC73                  ; F142 20 73 FC
        ldy $08                    ; F145 A4 08   
        lda $09                    ; F147 A5 09   
        clc                        ; F149 18      
        adc #$20                   ; F14A 69 20    ; " "
        tax                        ; F14C AA      
LF14D:
        sec                        ; F14D 38      
        sty $28                    ; F14E 84 28   
        txa                        ; F150 8A      
        sbc #$20                   ; F151 E9 20    ; " "
        sta $29                    ; F153 85 29   
        tya                        ; F155 98      
        adc #$7F                   ; F156 69 7F   
        tay                        ; F158 A8      
        txa                        ; F159 8A      
        sbc #$1F                   ; F15A E9 1F   
        tax                        ; F15C AA      
        and #$04                   ; F15D 29 04   
        beq LF16B                  ; F15F F0 0A   
        tya                        ; F161 98      
        cmp #$50                   ; F162 C9 50    ; "P"
        beq LF198                  ; F164 F0 32   
        adc #$28                   ; F166 69 28    ; "("
        tay                        ; F168 A8      
        ldx $48                    ; F169 A6 48   
LF16B:
        stx $2B                    ; F16B 86 2B   
        sty $2A                    ; F16D 84 2A   
        ldx #$08                   ; F16F A2 08   
LF171:
        ldy $20                    ; F171 A4 20   
LF173:
        lda ($2A),y                ; F173 B1 2A   
        sta ($28),y                ; F175 91 28   
        iny                        ; F177 C8      
        cpy $21                    ; F178 C4 21   
        bne LF173                  ; F17A D0 F7    ; laco (volta)
        clc                        ; F17C 18      
        lda #$04                   ; F17D A9 04   
        adc $2B                    ; F17F 65 2B   
        sta $2B                    ; F181 85 2B   
        lda #$04                   ; F183 A9 04   
        adc $29                    ; F185 65 29   
        sta $29                    ; F187 85 29   
        dex                        ; F189 CA      
        bne LF171                  ; F18A D0 E5    ; laco (volta)
        ldy $2A                    ; F18C A4 2A   
        ldx $2B                    ; F18E A6 2B   
        inc $06                    ; F190 E6 06   
        lda $06                    ; F192 A5 06   
        cmp $23                    ; F194 C5 23   
        bne LF14D                  ; F196 D0 B5    ; laco (volta)
LF198:
        ldy #$00                   ; F198 A0 00   
        jsr LFC9B                  ; F19A 20 9B FC
        ldx $23                    ; F19D A6 23   
        dex                        ; F19F CA      
        stx $25                    ; F1A0 86 25   
        pla                        ; F1A2 68      
        sta $24                    ; F1A3 85 24   
        rts                        ; F1A5 60      
        .byte $4C                                     ; F1A6 |L|
        asl a                      ; F1A7 0A      
        .byte $EC                                     ; F1A8 |l|
LF1A9:
        sty $35                    ; F1A9 84 35   
        stx $4E                    ; F1AB 86 4E   
        pha                        ; F1AD 48      
        jsr LFB7D                  ; F1AE 20 7D FB
        pla                        ; F1B1 68      
        cmp #$8D                   ; F1B2 C9 8D   
        beq LF1C7                  ; F1B4 F0 11   
        cmp #$90                   ; F1B6 C9 90   
        bne LF1C2                  ; F1B8 D0 08   
        jsr LFBB2                  ; F1BA 20 B2 FB
        lda #$00                   ; F1BD A9 00   
        jmp LF1E3                  ; F1BF 4C E3 F1
LF1C2:
        ldx $4E                    ; F1C2 A6 4E   
        ldy $35                    ; F1C4 A4 35   
        rts                        ; F1C6 60      
LF1C7:
        jmp LEC8A                  ; F1C7 4C 8A EC
LF1CA:
        php                        ; F1CA 08      
        lda $46                    ; F1CB A5 46   
        cmp #$03                   ; F1CD C9 03   
        beq LF1F5                  ; F1CF F0 24   
        cmp #$04                   ; F1D1 C9 04   
        beq LF1F9                  ; F1D3 F0 24   
        plp                        ; F1D5 28      
        ldx $25                    ; F1D6 A6 25   
        ldy $0442                  ; F1D8 AC 42 04
        tya                        ; F1DB 98      
        pha                        ; F1DC 48      
LF1DD:
        dex                        ; F1DD CA      
        dey                        ; F1DE 88      
        bne LF1DD                  ; F1DF D0 FC    ; laco (volta)
        pla                        ; F1E1 68      
        tay                        ; F1E2 A8      
LF1E3:
        pha                        ; F1E3 48      
        lda #$7F                   ; F1E4 A9 7F   
        jsr WAIT                   ; F1E6 20 A8 FC
        pla                        ; F1E9 68      
        jsr LC200                  ; F1EA 20 00 C2
        ldy #$01                   ; F1ED A0 01   
        sty $0442                  ; F1EF 8C 42 04
        jmp LF1C2                  ; F1F2 4C C2 F1
LF1F5:
        plp                        ; F1F5 28      
        jmp $9009                  ; F1F6 4C 09 90
LF1F9:
        plp                        ; F1F9 28      
        jmp $0818                  ; F1FA 4C 18 08
        .byte $FF,$FF,$FF                             ; F1FD |...|
GERCHR:
        .byte $00,$1C,$22,$2A,$3A,$1A,$02,$3C         ; F200 |.."*:..<|
        .byte $00,$08,$14,$22,$22,$3E,$22,$22         ; F208 |..."">""|
        .byte $00,$1E,$22,$22,$1E,$22,$22,$1E         ; F210 |..""."".|
        .byte $00,$1C,$22,$02,$02,$02,$22,$1C         ; F218 |.."...".|
        .byte $00,$1E,$22,$22,$22,$22,$22,$1E         ; F220 |..""""".|
        .byte $00,$3E,$02,$02,$1E,$02,$02,$3E         ; F228 |.>.....>|
        .byte $00,$3E,$02,$02,$1E,$02,$02,$02         ; F230 |.>......|
        .byte $00,$3C,$02,$02,$02,$32,$22,$3C         ; F238 |.<...2"<|
        .byte $00,$22,$22,$22,$3E,$22,$22,$22         ; F240 |.""">"""|
        .byte $00,$1C,$08,$08,$08,$08,$08,$1C         ; F248 |........|
        .byte $00,$20,$20,$20,$20,$20,$22,$1C         ; F250 |.     ".|
        .byte $00,$22,$12,$0A,$06,$0A,$12,$22         ; F258 |."....."|
        .byte $00,$02,$02,$02,$02,$02,$02,$3E         ; F260 |.......>|
        .byte $00,$22,$36,$2A,$2A,$22,$22,$22         ; F268 |."6**"""|
        .byte $00,$22,$22,$26,$2A,$32,$22,$22         ; F270 |.""&*2""|
        .byte $00,$1C,$22,$22,$22,$22,$22,$1C         ; F278 |..""""".|
        .byte $00,$1E,$22,$22,$1E,$02,$02,$02         ; F280 |..""....|
        .byte $00,$1C,$22,$22,$22,$2A,$12,$2C         ; F288 |.."""*.,|
        .byte $00,$1E,$22,$22,$1E,$0A,$12,$22         ; F290 |..""..."|
        .byte $00,$1C,$22,$02,$1C,$20,$22,$1C         ; F298 |..".. ".|
        .byte $00,$3E,$08,$08,$08,$08,$08,$08         ; F2A0 |.>......|
        .byte $00,$22,$22,$22,$22,$22,$22,$1C         ; F2A8 |."""""".|
        .byte $00,$22,$22,$22,$22,$22,$14,$08         ; F2B0 |."""""..|
        .byte $00,$22,$22,$22,$2A,$2A,$36,$22         ; F2B8 |."""**6"|
        .byte $00,$22,$22,$14,$08,$14,$22,$22         ; F2C0 |.""...""|
        .byte $00,$22,$22,$14,$08,$08,$08,$08         ; F2C8 |."".....|
        .byte $00,$3E,$20,$10,$08,$04,$02,$3E         ; F2D0 |.> ....>|
        .byte $00,$1F,$06,$06,$06,$06,$06,$1F         ; F2D8 |........|
        .byte $00,$00,$02,$04,$08,$10,$20,$00         ; F2E0 |...... .|
        .byte $00,$7C,$30,$30,$30,$30,$30,$7C         ; F2E8 |.|00000||
        .byte $00,$00,$00,$08,$14,$22,$00,$00         ; F2F0 |....."..|
        .byte $00,$00,$00,$00,$00,$00,$00,$3E         ; F2F8 |.......>|
        .byte $00,$00,$00,$00,$00,$00,$00,$00         ; F300 |........|
        .byte $00,$08,$08,$08,$08,$08,$00,$08         ; F308 |........|
        .byte $00,$14,$14,$14,$00,$00,$00,$00         ; F310 |........|
        .byte $00,$14,$14,$3E,$14,$3E,$14,$14         ; F318 |...>.>..|
        .byte $00,$10,$78,$14,$38,$50,$3C,$10         ; F320 |..x.8P<.|
        .byte $00,$06,$26,$10,$08,$04,$32,$30         ; F328 |..&...20|
        .byte $00,$08,$14,$14,$08,$54,$24,$58         ; F330 |.....T$X|
        .byte $00,$10,$10,$10,$00,$00,$00,$00         ; F338 |........|
        .byte $00,$08,$04,$02,$02,$02,$04,$08         ; F340 |........|
        .byte $00,$08,$10,$20,$20,$20,$10,$08         ; F348 |...   ..|
        .byte $00,$08,$2A,$1C,$08,$1C,$2A,$08         ; F350 |..*...*.|
        .byte $00,$00,$08,$08,$3E,$08,$08,$00         ; F358 |....>...|
        .byte $00,$00,$00,$00,$00,$08,$08,$04         ; F360 |........|
        .byte $00,$00,$00,$00,$3E,$00,$00,$00         ; F368 |....>...|
        .byte $00,$00,$00,$00,$00,$00,$00,$08         ; F370 |........|
        .byte $00,$00,$20,$10,$08,$04,$02,$00         ; F378 |.. .....|
        .byte $00,$1C,$22,$32,$2A,$26,$22,$1C         ; F380 |.."2*&".|
        .byte $00,$08,$0C,$08,$08,$08,$08,$1C         ; F388 |........|
        .byte $00,$1C,$22,$20,$18,$04,$02,$3E         ; F390 |.." ...>|
        .byte $00,$3E,$20,$10,$18,$20,$22,$1C         ; F398 |.> .. ".|
        .byte $00,$10,$18,$14,$12,$3E,$10,$10         ; F3A0 |.....>..|
        .byte $00,$3E,$02,$1E,$20,$20,$22,$1C         ; F3A8 |.>..  ".|
        .byte $00,$38,$04,$02,$1E,$22,$22,$1C         ; F3B0 |.8..."".|
        .byte $00,$3E,$20,$10,$08,$04,$04,$04         ; F3B8 |.> .....|
        .byte $00,$1C,$22,$22,$1C,$22,$22,$1C         ; F3C0 |..""."".|
        .byte $00,$1C,$22,$22,$3C,$20,$10,$0E         ; F3C8 |..""< ..|
        .byte $00,$00,$00,$08,$00,$08,$00,$00         ; F3D0 |........|
        .byte $00,$00,$00,$08,$08,$00,$08,$04         ; F3D8 |........|
        .byte $00,$10,$08,$04,$02,$04,$08,$10         ; F3E0 |........|
        .byte $00,$00,$00,$3E,$00,$3E,$00,$00         ; F3E8 |...>.>..|
        .byte $00,$04,$08,$10,$20,$10,$08,$04         ; F3F0 |.... ...|
        .byte $00,$1C,$22,$10,$08,$08,$00,$08         ; F3F8 |..".....|
GERGRF:
        .byte $00,$00,$00,$00,$00,$00,$00,$7F         ; F400 |........|
        .byte $00,$00,$00,$00,$00,$00,$7F,$7F         ; F408 |........|
        .byte $00,$00,$00,$00,$00,$7F,$7F,$7F         ; F410 |........|
        .byte $00,$00,$00,$00,$7F,$7F,$7F,$7F         ; F418 |........|
        .byte $00,$00,$00,$7F,$7F,$7F,$7F,$7F         ; F420 |........|
        .byte $00,$00,$7F,$7F,$7F,$7F,$7F,$7F         ; F428 |........|
        .byte $00,$7F,$7F,$7F,$7F,$7F,$7F,$7F         ; F430 |........|
        .byte $01,$01,$01,$01,$01,$01,$01,$01         ; F438 |........|
        .byte $03,$03,$03,$03,$03,$03,$03,$03         ; F440 |........|
        .byte $07,$07,$07,$07,$07,$07,$07,$07         ; F448 |........|
        .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F         ; F450 |........|
        .byte $1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F         ; F458 |........|
        .byte $3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F         ; F460 |????????|
        .byte $7F,$7F,$7F,$7F,$7F,$7F,$7F,$7F         ; F468 |........|
        .byte $00,$55,$2A,$7F,$80,$D5,$AA,$FF         ; F470 |.U*..U*.|
        .byte $00,$00,$7F,$00,$00,$7F,$00,$00         ; F478 |........|
        .byte $08,$08,$78,$08,$08,$78,$08,$08         ; F480 |..x..x..|
        .byte $08,$08,$7F,$08,$08,$7F,$08,$08         ; F488 |........|
        .byte $08,$08,$0F,$08,$08,$0F,$08,$08         ; F490 |........|
        .byte $00,$40,$60,$70,$78,$7C,$7E,$7F         ; F498 |.@`px|~.|
        .byte $00,$01,$03,$07,$0F,$1F,$3F,$7F         ; F4A0 |......?.|
        .byte $00,$7F,$7E,$7C,$78,$70,$60,$40         ; F4A8 |..~|xp`@|
        .byte $00,$7F,$3F,$1F,$0F,$07,$03,$01         ; F4B0 |..?.....|
        .byte $7F,$00,$00,$00,$00,$00,$00,$00         ; F4B8 |........|
        .byte $00,$00,$00,$00,$7F                     ; F4C0 |.....|
        brk                        ; F4C5 00      
        brk                        ; F4C6 00      
        brk                        ; F4C7 00      
        php                        ; F4C8 08      
        php                        ; F4C9 08      
        php                        ; F4CA 08      
        php                        ; F4CB 08      
        php                        ; F4CC 08      
        php                        ; F4CD 08      
        php                        ; F4CE 08      
        php                        ; F4CF 08      
        bpl $F4E2                  ; F4D0 10 10   
        bpl LF4E4                  ; F4D2 10 10   
        bpl LF4E6                  ; F4D4 10 10   
        bpl LF4E8                  ; F4D6 10 10   
        brk                        ; F4D8 00      
        rti                        ; F4D9 40      
        .byte $20,$10,$08,$04,$02,$01,$00,$01         ; F4DA | .......|
        .byte $02,$04                                 ; F4E2 |..|
LF4E4:
        php                        ; F4E4 08      
LF4E5:
        bpl LF507                  ; F4E5 10 20   
        rti                        ; F4E7 40      
LF4E8:
        brk                        ; F4E8 00      
        .byte $1C,$3E,$3E,$3E,$3E,$1C,$00,$00         ; F4E9 |.>>>>...|
        .byte $1C,$22,$22,$22,$22,$1C,$00,$08         ; F4F1 |.""""...|
        .byte $08,$08,$08,$7F,$00,$00,$00,$00         ; F4F9 |........|
        .byte $00,$00,$00,$7F,$08,$08                 ; F501 |......|
LF507:
        php                        ; F507 08      
        php                        ; F508 08      
        php                        ; F509 08      
        php                        ; F50A 08      
        php                        ; F50B 08      
        .byte $0F,$08,$08,$08,$08,$08,$08,$08         ; F50C |........|
        .byte $78,$08,$08,$08,$00,$08,$1C,$3E         ; F514 |x......>|
        .byte $7F,$7F,$1C,$3E,$00,$36,$7F,$7F         ; F51C |...>.6..|
        .byte $7F,$3E,$1C,$08,$00,$08,$1C,$3E         ; F524 |.>.....>|
        .byte $7F,$3E,$1C,$08,$00,$1C,$1C,$7F         ; F52C |.>......|
        .byte $7F,$6B,$08,$3E,$00,$00,$00,$00         ; F534 |.k.>....|
        .byte $78,$08,$08,$08,$00,$00,$00,$00         ; F53C |x.......|
        .byte $0F,$08,$08,$08,$08,$08,$08,$78         ; F544 |.......x|
        .byte $00,$00,$00,$00,$08,$08,$08,$0F         ; F54C |........|
        brk                        ; F554 00      
        brk                        ; F555 00      
        brk                        ; F556 00      
        brk                        ; F557 00      
        brk                        ; F558 00      
        brk                        ; F559 00      
        brk                        ; F55A 00      
        brk                        ; F55B 00      
        rts                        ; F55C 60      
        .byte $10,$08,$08,$00,$00,$00,$00,$03         ; F55D |........|
        .byte $04,$08,$08,$08,$08,$10,$60,$00         ; F565 |......`.|
        .byte $00,$00,$00,$08,$08,$04,$03,$00         ; F56D |........|
        .byte $00,$00,$00,$41,$22,$14,$08,$08         ; F575 |...A"...|
        .byte $14,$22,$41,$00,$08,$08,$00,$7F         ; F57D |."A.....|
        .byte $00,$08,$08,$08,$08,$08,$08,$7F         ; F585 |........|
        .byte $08,$08,$08,$20,$FF,$00,$FF,$03         ; F58D |... ....|
        .byte $FF,$3C,$B0,$B0,$B0,$B2,$CB,$D4         ; F595 |.<0002KT|
TABASC:
        .byte $FF,$FF,$FF,$FF,$C2,$82,$22,$12         ; F59D |....B.".|
        .byte $D6,$96,$2B,$1B,$C3,$83,$2A,$1A         ; F5A5 |V.+.C.*.|
        .byte $D8,$98,$2F,$17,$DA,$9A,$2E,$16         ; F5AD |X./.Z...|
        .byte $FF,$FF,$FF,$FF,$C7,$87,$20,$10         ; F5B5 |....G. .|
        .byte $C6,$86,$29,$19,$C4,$84,$28,$18         ; F5BD |F.).D.(.|
        .byte $D3,$93,$2D,$15,$C1,$81,$2C,$14         ; F5C5 |S.-.A.,.|
        .byte $A0,$A0,$A0,$34,$D4,$94,$1E,$0C         ; F5CD |   4T...|
        .byte $D2,$92,$27,$0B,$C5,$85,$26,$0A         ; F5D5 |R.'.E.&.|
        .byte $D7,$97,$25,$09,$D1,$91,$24,$08         ; F5DD |W.%.Q.$.|
        .byte $88,$88,$88,$3C,$B5,$B5,$A5,$05         ; F5E5 |...<55%.|
        .byte $B4,$B4,$A4,$04,$B3,$B3,$A3,$03         ; F5ED |44$.33#.|
        .byte $B2,$B2,$A2,$02,$B1,$B1,$A1,$01         ; F5F5 |22".11!.|
        .byte $95,$95,$95,$3D,$B6,$B6,$A6,$06         ; F5FD |...=66&.|
        .byte $B7,$45,$A7,$07,$B8,$B8,$A8,$36         ; F605 |7E'.88(6|
        .byte $B9,$B9,$A9,$37,$B0,$B0,$AA,$35         ; F60D |99)700*5|
        .byte $F1,$F1,$F1,$3E,$D9,$99,$31,$0D         ; F615 |qqq>Y.1.|
        .byte $D5,$95,$30,$0E,$C9,$89,$AD,$0F         ; F61D |U.0.I.-.|
        .byte $CF,$8F,$BD,$43,$D0,$90,$AB,$44         ; F625 |O.=CP.+D|
        .byte $F0,$F0,$F0,$3F,$C8,$88,$21,$11         ; F62D |ppp?H.!.|
        .byte $CA,$8A,$1F,$1C,$CB,$8B,$DE,$41         ; F635 |J...K.^A|
        .byte $CC,$8C,$C0,$42,$BA,$BA,$BB,$38         ; F63D |L.@B::;8|
        .byte $8D,$8D,$8D,$40,$CE,$8E,$23,$13         ; F645 |...@N.#.|
        .byte $CD,$8D,$32,$1D,$AC,$AC,$BC,$39         ; F64D |M.2.,,<9|
        .byte $AE,$AE,$BE,$3A,$BF,$BF,$AF,$3B         ; F655 |..>:??/;|
LF65D:
        ldx #$00                   ; F65D A2 00   
        ldy #$00                   ; F65F A0 00   
LF661:
        lda BUFIN,y                ; F661 B9 00 02
        sta $FD                    ; F664 85 FD   
        bmi LF67F                  ; F666 30 17   
        lda $0452                  ; F668 AD 52 04
        bne LF691                  ; F66B D0 24   
        lda $FD                    ; F66D A5 FD   
        jsr LF7EA                  ; F66F 20 EA F7
        bcs LF67F                  ; F672 B0 0B   
        lda $FD                    ; F674 A5 FD   
        sty $060A                  ; F676 8C 0A 06
        jsr LF6BE                  ; F679 20 BE F6
        jmp LF69C                  ; F67C 4C 9C F6
LF67F:
        lda $FD                    ; F67F A5 FD   
        cmp #$82                   ; F681 C9 82   
        bne LF69C                  ; F683 D0 17   
        lda #$01                   ; F685 A9 01   
        eor $0452                  ; F687 4D 52 04
        sta $0452                  ; F68A 8D 52 04
        iny                        ; F68D C8      
        jmp LF661                  ; F68E 4C 61 F6
LF691:
        lda #$F2                   ; F691 A9 F2    ; "r" (c/ bit 7)
        sta $060E,x                ; F693 9D 0E 06
        inx                        ; F696 E8      
        lda $FD                    ; F697 A5 FD   
        clc                        ; F699 18      
        adc #$40                   ; F69A 69 40    ; "@"
LF69C:
        sta $060E,x                ; F69C 9D 0E 06
        cmp #$8D                   ; F69F C9 8D   
        beq LF6A7                  ; F6A1 F0 04   
        iny                        ; F6A3 C8      
        inx                        ; F6A4 E8      
        bne LF661                  ; F6A5 D0 BA    ; laco (volta)
LF6A7:
        ldx #$00                   ; F6A7 A2 00   
        stx $0452                  ; F6A9 8E 52 04
        jsr LF6B0                  ; F6AC 20 B0 F6
        rts                        ; F6AF 60      
LF6B0:
        lda $060E,x                ; F6B0 BD 0E 06
        sta BUFIN,x                ; F6B3 9D 00 02
        cmp #$8D                   ; F6B6 C9 8D   
        beq LF6BD                  ; F6B8 F0 03   
        inx                        ; F6BA E8      
        bne LF6B0                  ; F6BB D0 F3    ; laco (volta)
LF6BD:
        rts                        ; F6BD 60      
LF6BE:
        jsr LF6D4                  ; F6BE 20 D4 F6
LF6C1:
        lda ($FB),y                ; F6C1 B1 FB   
        bmi LF6D0                  ; F6C3 30 0B   
        ora #$80                   ; F6C5 09 80   
        sta $060E,x                ; F6C7 9D 0E 06
        jsr LFFC1                  ; F6CA 20 C1 FF
        inx                        ; F6CD E8      
        bne LF6C1                  ; F6CE D0 F1    ; laco (volta)
LF6D0:
        ldy $060A                  ; F6D0 AC 0A 06
        rts                        ; F6D3 60      
LF6D4:
        cmp #$1E                   ; F6D4 C9 1E   
        bcc LF6DA                  ; F6D6 90 02   
        sbc #$16                   ; F6D8 E9 16   
LF6DA:
        tay                        ; F6DA A8      
        dey                        ; F6DB 88      
        lda $F707                  ; F6DC AD 07 F7
        sta $FB                    ; F6DF 85 FB   
        lda $F708                  ; F6E1 AD 08 F7
        sta $FC                    ; F6E4 85 FC   
        lda $F709,y                ; F6E6 B9 09 F7
        ldy #$00                   ; F6E9 A0 00   
        sec                        ; F6EB 38      
        sbc #$80                   ; F6EC E9 80   
        beq LF706                  ; F6EE F0 16   
        sta $0602                  ; F6F0 8D 02 06
LF6F3:
        lda ($FB),y                ; F6F3 B1 FB   
        bmi LF6FC                  ; F6F5 30 05   
        jsr LFFC1                  ; F6F7 20 C1 FF
        bne LF6F3                  ; F6FA D0 F7    ; laco (volta)
LF6FC:
        jsr LFFC1                  ; F6FC 20 C1 FF
        dec $0602                  ; F6FF CE 02 06
        beq LF706                  ; F702 F0 02   
        bne LF6F3                  ; F704 D0 ED    ; laco (volta)
LF706:
        rts                        ; F706 60      
        .byte $B0,$C3,$B3,$BB,$B7,$B6,$AC,$BC         ; F707 |0C3;76,<|
        .byte $EC,$9E,$AE,$B2,$87,$C1,$C7,$B1         ; F70F |l..2.AG1|
        .byte $84,$AB,$97,$B0,$82,$C5,$86,$B8         ; F717 |.+.0.E.8|
        .byte $C2,$83,$81,$AD,$C4,$93,$8D,$89         ; F71F |B..-D...|
        .byte $BF,$EB,$85,$E2,$A0,$88,$B9,$96         ; F727 |?k.b .9.|
        .byte $8E,$A2,$8F,$9D,$92,$91,$B4,$BA         ; F72F |."....4:|
        .byte $ED                                     ; F737 |m|
LF738:
        pha                        ; F738 48      
        lda $46                    ; F739 A5 46   
        bne LF741                  ; F73B D0 04   
        pla                        ; F73D 68      
        jmp LCA50                  ; F73E 4C 50 CA
LF741:
        pla                        ; F741 68      
        sty $FD                    ; F742 84 FD   
        ldy #$2E                   ; F744 A0 2E    ; "."
LF746:
        cmp $F709,y                ; F746 D9 09 F7
        beq LF753                  ; F749 F0 08   
        dey                        ; F74B 88      
        bpl LF746                  ; F74C 10 F8    ; laco (volta)
        ldy $FD                    ; F74E A4 FD   
        jmp LCA50                  ; F750 4C 50 CA
LF753:
        iny                        ; F753 C8      
        tya                        ; F754 98      
        cmp #$1E                   ; F755 C9 1E   
        bcc LF75C                  ; F757 90 03   
        clc                        ; F759 18      
        adc #$16                   ; F75A 69 16   
LF75C:
        ldy $FD                    ; F75C A4 FD   
        jsr LCE89                  ; F75E 20 89 CE
        lda #$00                   ; F761 A9 00   
        sta $0486                  ; F763 8D 86 04
        jmp LCA1C                  ; F766 4C 1C CA
LF769:
        sty $FD                    ; F769 84 FD   
        stx $0609                  ; F76B 8E 09 06
        pha                        ; F76E 48      
        lda $46                    ; F76F A5 46   
        beq LF77D                  ; F771 F0 0A   
        cmp #$03                   ; F773 C9 03   
        bne $F77A                  ; F775 D0 03   
        jmp $9000                  ; F777 4C 00 90
        .byte $4C,$0C                                 ; F77A |L.|
        php                        ; F77C 08      
LF77D:
        pla                        ; F77D 68      
        jsr LF6D4                  ; F77E 20 D4 F6
LF781:
        lda ($FB),y                ; F781 B1 FB   
        bmi LF78F                  ; F783 30 0A   
        ora #$80                   ; F785 09 80   
        jsr LF1A9                  ; F787 20 A9 F1
        jsr LFFC1                  ; F78A 20 C1 FF
        bne LF781                  ; F78D D0 F2    ; laco (volta)
LF78F:
        jsr LF1A9                  ; F78F 20 A9 F1
        ldx $0609                  ; F792 AE 09 06
        ldy $FD                    ; F795 A4 FD   
        rts                        ; F797 60      
LF798:
        lda $47                    ; F798 A5 47   
        beq LF79F                  ; F79A F0 03   
        jmp $0803                  ; F79C 4C 03 08
LF79F:
        lda $01FF,x                ; F79F BD FF 01
        bmi LF7DC                  ; F7A2 30 38   
        tay                        ; F7A4 A8      
        lda $49                    ; F7A5 A5 49   
        bne LF7E7                  ; F7A7 D0 3E   
        tya                        ; F7A9 98      
        jsr LF7EA                  ; F7AA 20 EA F7
        bcs LF7E7                  ; F7AD B0 38   
        lda $46                    ; F7AF A5 46   
        beq LF7BD                  ; F7B1 F0 0A   
        cmp #$04                   ; F7B3 C9 04   
        beq LF7BA                  ; F7B5 F0 03   
        jmp $9003                  ; F7B7 4C 03 90
LF7BA:
        jmp $0812                  ; F7BA 4C 12 08
LF7BD:
        lda $01FF,x                ; F7BD BD FF 01
        jsr LF6D4                  ; F7C0 20 D4 F6
        jsr LFBB2                  ; F7C3 20 B2 FB
        ldy #$00                   ; F7C6 A0 00   
LF7C8:
        lda ($FB),y                ; F7C8 B1 FB   
        bmi LF7D2                  ; F7CA 30 06   
        jsr LFC18                  ; F7CC 20 18 FC
        iny                        ; F7CF C8      
        bne LF7C8                  ; F7D0 D0 F6    ; laco (volta)
LF7D2:
        dex                        ; F7D2 CA      
        jsr LFC18                  ; F7D3 20 18 FC
        jsr LFBB2                  ; F7D6 20 B2 FB
        jmp LFD7C                  ; F7D9 4C 7C FD
LF7DC:
        cmp #$82                   ; F7DC C9 82   
        bne LF7E7                  ; F7DE D0 07   
        lda #$01                   ; F7E0 A9 01   
        eor $49                    ; F7E2 45 49   
        sta $49                    ; F7E4 85 49   
        dex                        ; F7E6 CA      
LF7E7:
        jmp LFD18                  ; F7E7 4C 18 FD
LF7EA:
        cmp #$46                   ; F7EA C9 46    ; "F"
        bcs LF7F7                  ; F7EC B0 09   
        cmp #$34                   ; F7EE C9 34    ; "4"
        bcs LF7F6                  ; F7F0 B0 04   
        cmp #$1E                   ; F7F2 C9 1E   
        bcs LF7F7                  ; F7F4 B0 01   
LF7F6:
        clc                        ; F7F6 18      
LF7F7:
        rts                        ; F7F7 60      
LF7F8:
        lda $27                    ; F7F8 A5 27   
        ora #$10                   ; F7FA 09 10   
        sta $27                    ; F7FC 85 27   
        rts                        ; F7FE 60      
        .byte $FF                                     ; F7FF |.|
PLOT2:
        jmp LEFCA                  ; F800 4C CA EF
LF803:
        lsr a                      ; F803 4A      
        php                        ; F804 08      
        jsr LFBF5                  ; F805 20 F5 FB
        jsr LFC73                  ; F808 20 73 FC
        lda $09                    ; F80B A5 09   
        plp                        ; F80D 28      
        bcc LF812                  ; F80E 90 02   
        adc #$0F                   ; F810 69 0F   
LF812:
        sta $09                    ; F812 85 09   
        rts                        ; F814 60      
        .byte $86,$EA,$EA,$EA                         ; F815 |.jjj|
HLINE:
        jsr PLOT2                  ; F819 20 00 F8
LF81C:
        cpy $2C                    ; F81C C4 2C   
        bcs LF831                  ; F81E B0 11   
        iny                        ; F820 C8      
        jsr LEFC8                  ; F821 20 C8 EF
        bcc LF81C                  ; F824 90 F6    ; laco (volta)
LF826:
        adc #$01                   ; F826 69 01   
VLINE:
        pha                        ; F828 48      
        jsr PLOT2                  ; F829 20 00 F8
        pla                        ; F82C 68      
        cmp $2D                    ; F82D C5 2D   
        bcc LF826                  ; F82F 90 F5    ; laco (volta)
LF831:
        rts                        ; F831 60      
CLRSCR:
        .byte $A0,$2F,$D0,$02                         ; F832 | /P.|
CLRTOP:
        ldy #$27                   ; F836 A0 27    ; "'"
        sty $2D                    ; F838 84 2D   
        ldy #$27                   ; F83A A0 27    ; "'"
LF83C:
        lda #$00                   ; F83C A9 00   
        sta $30                    ; F83E 85 30   
        jsr VLINE                  ; F840 20 28 F8
        dey                        ; F843 88      
        bpl LF83C                  ; F844 10 F6    ; laco (volta)
        rts                        ; F846 60      
LF847:
        pha                        ; F847 48      
        lsr a                      ; F848 4A      
        and #$03                   ; F849 29 03   
        ora $48                    ; F84B 05 48   
        sta $27                    ; F84D 85 27   
        pla                        ; F84F 68      
        and #$18                   ; F850 29 18   
        bcc LF856                  ; F852 90 02   
        adc #$7F                   ; F854 69 7F   
LF856:
        sta $26                    ; F856 85 26   
        asl a                      ; F858 0A      
        asl a                      ; F859 0A      
        ora $26                    ; F85A 05 26   
        sta $26                    ; F85C 85 26   
        rts                        ; F85E 60      
NEXTCOL:
        lda $30                    ; F85F A5 30   
        clc                        ; F861 18      
        adc #$03                   ; F862 69 03   
SETCOL:
        and #$0F                   ; F864 29 0F   
        sta $30                    ; F866 85 30   
        rts                        ; F868 60      
SCRN:
        lsr a                      ; F869 4A      
        php                        ; F86A 08      
        jsr LF847                  ; F86B 20 47 F8
        plp                        ; F86E 28      
        bcc LF874                  ; F86F 90 03   
        jsr LF7F8                  ; F871 20 F8 F7
LF874:
        lda ($26),y                ; F874 B1 26   
        pha                        ; F876 48      
        tya                        ; F877 98      
        lsr a                      ; F878 4A      
        pla                        ; F879 68      
        bcc LF87F                  ; F87A 90 03   
        jsr LEF2B                  ; F87C 20 2B EF
LF87F:
        lsr a                      ; F87F 4A      
        sec                        ; F880 38      
        jmp LFA65                  ; F881 4C 65 FA
        .byte $EA                                     ; F884 |j|
LF885:
        ldx $3A                    ; F885 A6 3A   
        ldy $3B                    ; F887 A4 3B   
        jsr LFD96                  ; F889 20 96 FD
        jsr PRBLNK                 ; F88C 20 48 F9
        lda ($3A,x)                ; F88F A1 3A   
LF891:
        tay                        ; F891 A8      
        lsr a                      ; F892 4A      
        bcc LF89E                  ; F893 90 09   
        ror a                      ; F895 6A      
        bcs LF8A8                  ; F896 B0 10   
        cmp #$A2                   ; F898 C9 A2    ; """ (c/ bit 7)
        beq LF8A8                  ; F89A F0 0C   
        and #$87                   ; F89C 29 87   
LF89E:
        lsr a                      ; F89E 4A      
        tax                        ; F89F AA      
        lda FMT1,x                 ; F8A0 BD 62 F9
        jsr LFA65                  ; F8A3 20 65 FA
        bne LF8AC                  ; F8A6 D0 04   
LF8A8:
        ldy #$80                   ; F8A8 A0 80   
        lda #$00                   ; F8AA A9 00   
LF8AC:
        tax                        ; F8AC AA      
        lda FMT2,x                 ; F8AD BD A6 F9
        sta $2E                    ; F8B0 85 2E   
        and #$03                   ; F8B2 29 03   
        sta $2F                    ; F8B4 85 2F   
        tya                        ; F8B6 98      
        and #$8F                   ; F8B7 29 8F   
        tax                        ; F8B9 AA      
        tya                        ; F8BA 98      
        ldy #$03                   ; F8BB A0 03   
        cpx #$8A                   ; F8BD E0 8A   
        beq LF8CC                  ; F8BF F0 0B   
LF8C1:
        lsr a                      ; F8C1 4A      
        bcc LF8CC                  ; F8C2 90 08   
        lsr a                      ; F8C4 4A      
LF8C5:
        lsr a                      ; F8C5 4A      
        ora #$20                   ; F8C6 09 20    ; " "
        dey                        ; F8C8 88      
        bne LF8C5                  ; F8C9 D0 FA    ; laco (volta)
        iny                        ; F8CB C8      
LF8CC:
        dey                        ; F8CC 88      
        bne LF8C1                  ; F8CD D0 F2    ; laco (volta)
        rts                        ; F8CF 60      
LF8D0:
        jsr LF885                  ; F8D0 20 85 F8
        pha                        ; F8D3 48      
LF8D4:
        lda ($3A),y                ; F8D4 B1 3A   
        jsr PRBYTE                 ; F8D6 20 DA FD
        ldx #$01                   ; F8D9 A2 01   
LF8DB:
        jsr PRBL2                  ; F8DB 20 4A F9
        cpy $2F                    ; F8DE C4 2F   
        iny                        ; F8E0 C8      
        bcc LF8D4                  ; F8E1 90 F1    ; laco (volta)
        ldx #$03                   ; F8E3 A2 03   
        cpy #$04                   ; F8E5 C0 04   
        bcc LF8DB                  ; F8E7 90 F2    ; laco (volta)
        pla                        ; F8E9 68      
        tay                        ; F8EA A8      
        lda MNEML,y                ; F8EB B9 C0 F9
        sta $2C                    ; F8EE 85 2C   
        lda MNEMR,y                ; F8F0 B9 00 FA
        sta $2D                    ; F8F3 85 2D   
LF8F5:
        lda #$00                   ; F8F5 A9 00   
        ldy #$05                   ; F8F7 A0 05   
LF8F9:
        asl $2D                    ; F8F9 06 2D   
        rol $2C                    ; F8FB 26 2C   
        rol a                      ; F8FD 2A      
        dey                        ; F8FE 88      
        bne LF8F9                  ; F8FF D0 F8    ; laco (volta)
        adc #$BF                   ; F901 69 BF    ; "?" (c/ bit 7)
        jsr COUT                   ; F903 20 ED FD
        dex                        ; F906 CA      
        bne LF8F5                  ; F907 D0 EC    ; laco (volta)
        jsr PRBLNK                 ; F909 20 48 F9
        ldy $2F                    ; F90C A4 2F   
        ldx #$06                   ; F90E A2 06   
LF910:
        cpx #$03                   ; F910 E0 03   
        beq LF930                  ; F912 F0 1C   
LF914:
        asl $2E                    ; F914 06 2E   
        bcc LF926                  ; F916 90 0E   
        lda $F9B3,x                ; F918 BD B3 F9
        jsr COUT                   ; F91B 20 ED FD
        lda $F9B9,x                ; F91E BD B9 F9
        beq LF926                  ; F921 F0 03   
        jsr COUT                   ; F923 20 ED FD
LF926:
        dex                        ; F926 CA      
        bne LF910                  ; F927 D0 E7    ; laco (volta)
        rts                        ; F929 60      
LF92A:
        dey                        ; F92A 88      
        bmi LF914                  ; F92B 30 E7    ; laco (volta)
        jsr PRBYTE                 ; F92D 20 DA FD
LF930:
        lda $2E                    ; F930 A5 2E   
        cmp #$E8                   ; F932 C9 E8    ; "h" (c/ bit 7)
        lda ($3A),y                ; F934 B1 3A   
        bcc LF92A                  ; F936 90 F2    ; laco (volta)
        jsr LF956                  ; F938 20 56 F9
        tax                        ; F93B AA      
        inx                        ; F93C E8      
        bne LF940                  ; F93D D0 01   
        iny                        ; F93F C8      
LF940:
        tya                        ; F940 98      
PRNTAX:
        jsr PRBYTE                 ; F941 20 DA FD
        txa                        ; F944 8A      
        jmp PRBYTE                 ; F945 4C DA FD
PRBLNK:
        ldx #$03                   ; F948 A2 03   
PRBL2:
        lda #$A0                   ; F94A A9 A0    ; " " (c/ bit 7)
        jsr COUT                   ; F94C 20 ED FD
        dex                        ; F94F CA      
        bne PRBL2                  ; F950 D0 F8    ; laco (volta)
        rts                        ; F952 60      
LF953:
        sec                        ; F953 38      
        lda $2F                    ; F954 A5 2F   
LF956:
        ldy $3B                    ; F956 A4 3B   
        tax                        ; F958 AA      
        bpl LF95C                  ; F959 10 01   
        dey                        ; F95B 88      
LF95C:
        adc $3A                    ; F95C 65 3A   
        bcc LF961                  ; F95E 90 01   
        iny                        ; F960 C8      
LF961:
        rts                        ; F961 60      
FMT1:
        .byte $04,$20,$54,$30,$0D,$80,$04,$90         ; F962 |. T0....|
        .byte $03,$22,$54,$33,$0D,$80,$04,$90         ; F96A |."T3....|
        .byte $04,$20,$54,$33,$0D,$80,$04,$90         ; F972 |. T3....|
        .byte $04,$20,$54,$3B,$0D,$80,$04,$90         ; F97A |. T;....|
        .byte $00,$22,$44,$33,$0D,$C8,$44,$00         ; F982 |."D3.HD.|
        .byte $11,$22,$44,$33,$0D,$C8,$44,$A9         ; F98A |."D3.HD)|
        .byte $01,$22,$44,$33,$0D,$80,$04,$90         ; F992 |."D3....|
        .byte $01,$22,$44,$33,$0D,$80,$04,$90         ; F99A |."D3....|
        .byte $26,$31,$87,$9A                         ; F9A2 |&1..|
FMT2:
        .byte $00,$21,$81,$82,$00,$00,$59,$4D         ; F9A6 |.!....YM|
        .byte $91,$92,$86,$4A,$85,$9D                 ; F9AE |...J..|
CHAR1:
        .byte $AC,$A9,$AC,$A3,$A8,$A4                 ; F9B4 |,),#($|
CHAR2:
        .byte $D9,$00,$D8,$A4,$A4,$00                 ; F9BA |Y.X$$.|
MNEML:
        .byte $1C,$8A,$1C,$23,$5D,$8B,$1B,$A1         ; F9C0 |...#]..!|
        .byte $9D,$8A,$1D,$23,$9D,$8B,$1D,$A1         ; F9C8 |...#...!|
        .byte $00,$29,$19,$AE,$69,$A8,$19,$23         ; F9D0 |.)..i(.#|
        .byte $24,$53,$1B,$23,$24,$53,$19,$A1         ; F9D8 |$S.#$S.!|
        .byte $00,$1A,$5B,$5B,$A5,$69,$24,$24         ; F9E0 |..[[%i$$|
        .byte $AE,$AE,$A8,$AD,$29,$00,$7C,$00         ; F9E8 |..(-).|.|
        .byte $15,$9C,$6D,$9C,$A5,$69,$29,$53         ; F9F0 |..m.%i)S|
        .byte $84,$13,$34,$11,$A5,$69,$23,$A0         ; F9F8 |..4.%i# |
MNEMR:
        .byte $D8,$62,$5A,$48,$26,$62,$94,$88         ; FA00 |XbZH&b..|
        .byte $54,$44,$C8,$54,$68,$44,$E8,$94         ; FA08 |TDHThDh.|
        .byte $00,$B4,$08,$84,$74,$B4,$28,$6E         ; FA10 |.4..t4(n|
        .byte $74,$F4,$CC,$4A,$72,$F2,$A4,$8A         ; FA18 |ttLJrr$.|
        .byte $00,$AA,$A2,$A2,$74,$74,$74,$72         ; FA20 |.*""tttr|
        .byte $44,$68,$B2,$32,$B2,$00,$22,$00         ; FA28 |Dh222.".|
        .byte $1A,$1A,$26,$26,$72,$72,$88,$C8         ; FA30 |..&&rr.H|
        .byte $C4,$CA,$26,$48,$44,$44,$A2,$C8         ; FA38 |DJ&HDD"H|
        sta $45                    ; FA40 85 45   
        pla                        ; FA42 68      
        pha                        ; FA43 48      
        asl a                      ; FA44 0A      
        asl a                      ; FA45 0A      
        asl a                      ; FA46 0A      
        bmi LFA4C                  ; FA47 30 03   
        jmp (IRQLOCL)              ; FA49 6C FE 03
LFA4C:
        plp                        ; FA4C 28      
        jsr LFB9F                  ; FA4D 20 9F FB
        pla                        ; FA50 68      
        sta $3A                    ; FA51 85 3A   
        pla                        ; FA53 68      
        sta $3B                    ; FA54 85 3B   
        jmp ($03F0)                ; FA56 6C F0 03
        .byte $20,$85,$F8,$20,$CF,$FA,$4C,$5D         ; FA59 | .x OzL]|
        .byte $FF                                     ; FA61 |.|
        jmp LFA6E                  ; FA62 4C 6E FA
LFA65:
        bcc LFA6B                  ; FA65 90 04   
        lsr a                      ; FA67 4A      
        lsr a                      ; FA68 4A      
        lsr a                      ; FA69 4A      
        lsr a                      ; FA6A 4A      
LFA6B:
        and #$0F                   ; FA6B 29 0F   
        rts                        ; FA6D 60      
LFA6E:
        cld                        ; FA6E D8      
        jsr SETNORM                ; FA6F 20 84 FE
        jsr LFB3B                  ; FA72 20 3B FB
        jsr SETVID                 ; FA75 20 93 FE
        jsr SETKBD                 ; FA78 20 89 FE
        jsr BELL                   ; FA7B 20 3A FF
        lda SOFTEVH                ; FA7E AD F3 03
        eor #$A5                   ; FA81 49 A5    ; "%" (c/ bit 7)
        cmp PWREDUP                ; FA83 CD F4 03
        bne LFAA5                  ; FA86 D0 1D   
        lda SOFTEVL                ; FA88 AD F2 03
        bne LFA9F                  ; FA8B D0 12   
        lda #$C2                   ; FA8D A9 C2    ; "B" (c/ bit 7)
        cmp SOFTEVH                ; FA8F CD F3 03
        bne LFA9F                  ; FA92 D0 0B   
LFA94:
        ldy #$D3                   ; FA94 A0 D3    ; "S" (c/ bit 7)
        sty SOFTEVL                ; FA96 8C F2 03
        jsr LEF33                  ; FA99 20 33 EF
        jmp LC2D0                  ; FA9C 4C D0 C2
LFA9F:
        jsr LEF33                  ; FA9F 20 33 EF
        jmp (SOFTEVL)              ; FAA2 6C F2 03
LFAA5:
        jsr LEC79                  ; FAA5 20 79 EC
        jsr LFB5F                  ; FAA8 20 5F FB
        ldx #$05                   ; FAAB A2 05   
LFAAD:
        lda $FB97,x                ; FAAD BD 97 FB
        sta $03EF,x                ; FAB0 9D EF 03
        dex                        ; FAB3 CA      
        bne LFAAD                  ; FAB4 D0 F7    ; laco (volta)
        stx $00                    ; FAB6 86 00   
        lda #$C1                   ; FAB8 A9 C1    ; "A" (c/ bit 7)
        sta $01                    ; FABA 85 01   
        ldy #$07                   ; FABC A0 07   
LFABE:
        lda ($00),y                ; FABE B1 00   
        cmp $F58F,y                ; FAC0 D9 8F F5
        bne LFA94                  ; FAC3 D0 CF    ; laco (volta)
        dey                        ; FAC5 88      
        dey                        ; FAC6 88      
        bpl LFABE                  ; FAC7 10 F5    ; laco (volta)
        jmp ($0000)                ; FAC9 6C 00 00
        jsr CROUT                  ; FACC 20 8E FD
        lda #$F0                   ; FACF A9 F0    ; "p" (c/ bit 7)
        sta $40                    ; FAD1 85 40   
        lda #$07                   ; FAD3 A9 07   
        sta $41                    ; FAD5 85 41   
        ldx #$FB                   ; FAD7 A2 FB    ; "{" (c/ bit 7)
LFAD9:
        lda #$A0                   ; FAD9 A9 A0    ; " " (c/ bit 7)
        jsr COUT                   ; FADB 20 ED FD
        lda LFDCA,x                ; FADE BD CA FD
        jsr COUT                   ; FAE1 20 ED FD
        lda #$BD                   ; FAE4 A9 BD    ; "=" (c/ bit 7)
        jsr COUT                   ; FAE6 20 ED FD
        lda $06F5,x                ; FAE9 BD F5 06
        jsr PRBYTE                 ; FAEC 20 DA FD
        inx                        ; FAEF E8      
        bmi LFAD9                  ; FAF0 30 E7    ; laco (volta)
        rts                        ; FAF2 60      
LFAF3:
        lda $FDF3,y                ; FAF3 B9 F3 FD
        jsr COUT                   ; FAF6 20 ED FD
        iny                        ; FAF9 C8      
        dex                        ; FAFA CA      
        bne LFAF3                  ; FAFB D0 F6    ; laco (volta)
        rts                        ; FAFD 60      
        .byte $FF,$FF,$FF,$FF                         ; FAFE |....|
GETCHAR:
        jsr LF014                  ; FB02 20 14 F0
LFB05:
        lda $27                    ; FB05 A5 27   
        asl a                      ; FB07 0A      
        asl a                      ; FB08 0A      
        bit $27                    ; FB09 24 27   
        php                        ; FB0B 08      
        adc #$00                   ; FB0C 69 00   
        plp                        ; FB0E 28      
        bpl LFB14                  ; FB0F 10 03   
        clc                        ; FB11 18      
        adc #$02                   ; FB12 69 02   
LFB14:
        stx $048E                  ; FB14 8E 8E 04
        tax                        ; FB17 AA      
        lda TABASC,x               ; FB18 BD 9D F5
        ldx $048E                  ; FB1B AE 8E 04
        sec                        ; FB1E 38      
        rts                        ; FB1F 60      
LFB20:
        ldy $24                    ; FB20 A4 24   
        jsr LF0B8                  ; FB22 20 B8 F0
LFB25:
        inc $24                    ; FB25 E6 24   
        lda $24                    ; FB27 A5 24   
        cmp $21                    ; FB29 C5 21   
        bcs LFB2E                  ; FB2B B0 01   
        rts                        ; FB2D 60      
LFB2E:
        jmp LF117                  ; FB2E 4C 17 F1
LFB31:
        ldy $20                    ; FB31 A4 20   
        sty $24                    ; FB33 84 24   
        rts                        ; FB35 60      
        .byte $FF,$FF,$FF,$FF,$FF                     ; FB36 |.....|
LFB3B:
        jsr LEC79                  ; FB3B 20 79 EC
INIT:
        lda #$00                   ; FB3E A9 00   
        sta $07F3                  ; FB40 8D F3 07
        lda #$00                   ; FB43 A9 00   
        beq LFB4C                  ; FB45 F0 05   
        jsr CLRTOP                 ; FB47 20 36 F8
        lda #$14                   ; FB4A A9 14   
LFB4C:
        sta $22                    ; FB4C 85 22   
        lda #$00                   ; FB4E A9 00   
        sta $20                    ; FB50 85 20   
        lda #$28                   ; FB52 A9 28    ; "("
        sta $21                    ; FB54 85 21   
        lda #$18                   ; FB56 A9 18   
        sta $23                    ; FB58 85 23   
        lda #$17                   ; FB5A A9 17   
LFB5C:
        sta $25                    ; FB5C 85 25   
        rts                        ; FB5E 60      
LFB5F:
        jsr LFC58                  ; FB5F 20 58 FC
        lda #$0E                   ; FB62 A9 0E   
        sta $24                    ; FB64 85 24   
        ldy #$06                   ; FB66 A0 06   
LFB68:
        lda $F596,y                ; FB68 B9 96 F5
        jsr LF0B8                  ; FB6B 20 B8 F0
        inc $24                    ; FB6E E6 24   
        dey                        ; FB70 88      
        bne LFB68                  ; FB71 D0 F5    ; laco (volta)
        rts                        ; FB73 60      
        .byte $AD,$F3,$03,$49,$A5,$8D,$F4,$03         ; FB74 |-s.I%.t.|
        .byte $60                                     ; FB7C |`|
LFB7D:
        cmp #$8D                   ; FB7D C9 8D   
        bne LFB95                  ; FB7F D0 14   
        jsr SCAN1                  ; FB81 20 43 F0
        bcc LFB93                  ; FB84 90 0D   
        cmp #$93                   ; FB86 C9 93   
        bne LFB93                  ; FB88 D0 09   
LFB8A:
        jsr SCAN1                  ; FB8A 20 43 F0
        bcc LFB8A                  ; FB8D 90 FB    ; laco (volta)
        cmp #$91                   ; FB8F C9 91   
        bne LFB8A                  ; FB91 D0 F7    ; laco (volta)
LFB93:
        lda #$8D                   ; FB93 A9 8D   
LFB95:
        jmp LFBFD                  ; FB95 4C FD FB
        .byte $59,$FA,$D0,$C2,$67,$85,$45             ; FB98 |YzPBg.E|
LFB9F:
        stx $07F1                  ; FB9F 8E F1 07
        lda $45                    ; FBA2 A5 45   
        sta $07F0                  ; FBA4 8D F0 07
        jmp LFF4D                  ; FBA7 4C 4D FF
        .byte $00,$2A,$55,$7F,$80,$AA,$D5,$FF         ; FBAA |.*U..*U.|
LFBB2:
        pha                        ; FBB2 48      
        tya                        ; FBB3 98      
        pha                        ; FBB4 48      
        jsr LFBF3                  ; FBB5 20 F3 FB
        jsr LFC73                  ; FBB8 20 73 FC
        ldy #$00                   ; FBBB A0 00   
        clc                        ; FBBD 18      
        lda $08                    ; FBBE A5 08   
        adc $24                    ; FBC0 65 24   
        sta $08                    ; FBC2 85 08   
LFBC4:
        lda ($08),y                ; FBC4 B1 08   
        eor #$7F                   ; FBC6 49 7F   
        sta ($08),y                ; FBC8 91 08   
        lda $09                    ; FBCA A5 09   
        adc #$04                   ; FBCC 69 04   
        sta $09                    ; FBCE 85 09   
        and #$40                   ; FBD0 29 40    ; "@"
        beq LFBC4                  ; FBD2 F0 F0    ; laco (volta)
        pla                        ; FBD4 68      
        tay                        ; FBD5 A8      
        pla                        ; FBD6 68      
        rts                        ; FBD7 60      
        .byte $EA                                     ; FBD8 |j|
LFBD9:
        cmp #$87                   ; FBD9 C9 87   
        bne LFBEF                  ; FBDB D0 12   
BELL1:
        lda #$40                   ; FBDD A9 40    ; "@"
        jsr WAIT                   ; FBDF 20 A8 FC
        ldy #$C0                   ; FBE2 A0 C0    ; "@" (c/ bit 7)
LFBE4:
        lda #$0C                   ; FBE4 A9 0C   
        jsr WAIT                   ; FBE6 20 A8 FC
        lda $C030                  ; FBE9 AD 30 C0 ; E/S $C030 (leitura): inverte o alto-falante
        dey                        ; FBEC 88      
        bne LFBE4                  ; FBED D0 F5    ; laco (volta)
LFBEF:
        rts                        ; FBEF 60      
LFBF0:
        jmp LFB20                  ; FBF0 4C 20 FB
LFBF3:
        lda $25                    ; FBF3 A5 25   
LFBF5:
        asl a                      ; FBF5 0A      
        asl a                      ; FBF6 0A      
        asl a                      ; FBF7 0A      
        sta $E3                    ; FBF8 85 E3   
        rts                        ; FBFA 60      
        .byte $EA,$EA                                 ; FBFB |jj|
LFBFD:
        cmp #$F0                   ; FBFD C9 F0    ; "p" (c/ bit 7)
        beq LFC23                  ; FBFF F0 22   
        cmp #$F1                   ; FC01 C9 F1    ; "q" (c/ bit 7)
        beq LFC66                  ; FC03 F0 61   
        cmp #$A0                   ; FC05 C9 A0    ; " " (c/ bit 7)
        bcs LFBF0                  ; FC07 B0 E7    ; laco (volta)
        tay                        ; FC09 A8      
        bpl LFBF0                  ; FC0A 10 E4    ; laco (volta)
        cmp #$8D                   ; FC0C C9 8D   
        beq LFC62                  ; FC0E F0 52   
        cmp #$8A                   ; FC10 C9 8A   
        beq LFC66                  ; FC12 F0 52   
        cmp #$88                   ; FC14 C9 88   
        bne LFBD9                  ; FC16 D0 C1    ; laco (volta)
LFC18:
        lda $24                    ; FC18 A5 24   
        cmp $20                    ; FC1A C5 20   
        bne LFC20                  ; FC1C D0 02   
        inx                        ; FC1E E8      
        rts                        ; FC1F 60      
LFC20:
        dec $24                    ; FC20 C6 24   
        rts                        ; FC22 60      
LFC23:
        lda $22                    ; FC23 A5 22   
        cmp $25                    ; FC25 C5 25   
        bcs LFC2C                  ; FC27 B0 03   
        dec $25                    ; FC29 C6 25   
LFC2B:
        nop                        ; FC2B EA      
LFC2C:
        rts                        ; FC2C 60      
LFC2D:
        lda #$DC                   ; FC2D A9 DC    ; "\" (c/ bit 7)
        jsr COUT                   ; FC2F 20 ED FD
        rts                        ; FC32 60      
LFC33:
        jsr LF01B                  ; FC33 20 1B F0
        jsr CIN                    ; FC36 20 0C FD
        rts                        ; FC39 60      
        .byte $AE,$F1,$07,$AC,$F2,$07,$28,$60         ; FC3A |.q.,r.(`|
        .byte $A4,$24,$A5,$25                         ; FC42 |$$%%|
LFC46:
        jsr LFC9B                  ; FC46 20 9B FC
        inc $25                    ; FC49 E6 25   
        lda $25                    ; FC4B A5 25   
        cmp $23                    ; FC4D C5 23   
        bcc LFC46                  ; FC4F 90 F5    ; laco (volta)
        sty $24                    ; FC51 84 24   
        ldy $22                    ; FC53 A4 22   
        sty $25                    ; FC55 84 25   
        rts                        ; FC57 60      
LFC58:
        lda $22                    ; FC58 A5 22   
        sta $25                    ; FC5A 85 25   
        jsr LFB31                  ; FC5C 20 31 FB
        jmp LFC46                  ; FC5F 4C 46 FC
LFC62:
        lda $20                    ; FC62 A5 20   
        sta $24                    ; FC64 85 24   
LFC66:
        inc $25                    ; FC66 E6 25   
        lda $25                    ; FC68 A5 25   
        cmp $23                    ; FC6A C5 23   
        bcc LFC2B                  ; FC6C 90 BD    ; laco (volta)
        dec $25                    ; FC6E C6 25   
        jmp LF136                  ; FC70 4C 36 F1
LFC73:
        lda $E3                    ; FC73 A5 E3   
        asl a                      ; FC75 0A      
        asl a                      ; FC76 0A      
        and #$1C                   ; FC77 29 1C   
        sta $09                    ; FC79 85 09   
        lda $E3                    ; FC7B A5 E3   
        ror a                      ; FC7D 6A      
        ror a                      ; FC7E 6A      
        ror a                      ; FC7F 6A      
        ror a                      ; FC80 6A      
        and #$03                   ; FC81 29 03   
        ora $09                    ; FC83 05 09   
        ora $48                    ; FC85 05 48   
        sta $09                    ; FC87 85 09   
        lda $E3                    ; FC89 A5 E3   
        ror a                      ; FC8B 6A      
        and #$E0                   ; FC8C 29 E0    ; "`" (c/ bit 7)
        sta $08                    ; FC8E 85 08   
        ror a                      ; FC90 6A      
        ror a                      ; FC91 6A      
        and #$18                   ; FC92 29 18   
        ora $08                    ; FC94 05 08   
        sta $08                    ; FC96 85 08   
        rts                        ; FC98 60      
LFC99:
        ldy $24                    ; FC99 A4 24   
LFC9B:
        lda #$A0                   ; FC9B A9 A0    ; " " (c/ bit 7)
LFC9D:
        jsr LF0B6                  ; FC9D 20 B6 F0
        iny                        ; FCA0 C8      
        cpy $21                    ; FCA1 C4 21   
        bcc LFC9D                  ; FCA3 90 F8    ; laco (volta)
        ldy $20                    ; FCA5 A4 20   
        rts                        ; FCA7 60      
WAIT:
        sec                        ; FCA8 38      
LFCA9:
        pha                        ; FCA9 48      
LFCAA:
        sbc #$01                   ; FCAA E9 01   
        bne LFCAA                  ; FCAC D0 FC    ; laco (volta)
        pla                        ; FCAE 68      
        sbc #$01                   ; FCAF E9 01   
        bne LFCA9                  ; FCB1 D0 F6    ; laco (volta)
        rts                        ; FCB3 60      
LFCB4:
        inc $42                    ; FCB4 E6 42   
        bne LFCBA                  ; FCB6 D0 02   
        inc $43                    ; FCB8 E6 43   
LFCBA:
        lda $3C                    ; FCBA A5 3C   
        cmp $3E                    ; FCBC C5 3E   
        lda $3D                    ; FCBE A5 3D   
        sbc $3F                    ; FCC0 E5 3F   
        inc $3C                    ; FCC2 E6 3C   
        bne LFCC8                  ; FCC4 D0 02   
        inc $3D                    ; FCC6 E6 3D   
LFCC8:
        rts                        ; FCC8 60      
LFCC9:
        ldy #$4B                   ; FCC9 A0 4B    ; "K"
        jsr LFCDB                  ; FCCB 20 DB FC
        bne LFCC9                  ; FCCE D0 F9    ; laco (volta)
        adc #$FE                   ; FCD0 69 FE    ; "~" (c/ bit 7)
        bcs LFCC9                  ; FCD2 B0 F5    ; laco (volta)
        ldy #$21                   ; FCD4 A0 21    ; "!"
LFCD6:
        jsr LFCDB                  ; FCD6 20 DB FC
        iny                        ; FCD9 C8      
        iny                        ; FCDA C8      
LFCDB:
        dey                        ; FCDB 88      
        bne LFCDB                  ; FCDC D0 FD    ; laco (volta)
        bcc LFCE5                  ; FCDE 90 05   
        ldy #$32                   ; FCE0 A0 32    ; "2"
LFCE2:
        dey                        ; FCE2 88      
        bne LFCE2                  ; FCE3 D0 FD    ; laco (volta)
LFCE5:
        ldy $C020                  ; FCE5 AC 20 C0 ; E/S $C020 (leitura): inverte a saida do cassete
        ldy #$2C                   ; FCE8 A0 2C    ; ","
        dex                        ; FCEA CA      
        rts                        ; FCEB 60      
LFCEC:
        ldx #$08                   ; FCEC A2 08   
LFCEE:
        pha                        ; FCEE 48      
        jsr LFCFA                  ; FCEF 20 FA FC
        pla                        ; FCF2 68      
        rol a                      ; FCF3 2A      
        ldy #$3A                   ; FCF4 A0 3A    ; ":"
        dex                        ; FCF6 CA      
        bne LFCEE                  ; FCF7 D0 F5    ; laco (volta)
        rts                        ; FCF9 60      
LFCFA:
        jsr LFCFD                  ; FCFA 20 FD FC
LFCFD:
        dey                        ; FCFD 88      
        lda $C010                  ; FCFE AD 10 C0 ; E/S $C010 (leitura): porta de ENTRADA: teclas, ocupado da impressora, entrada do cassete
        eor $2F                    ; FD01 45 2F   
        bpl LFCFD                  ; FD03 10 F8    ; laco (volta)
        eor $2F                    ; FD05 45 2F   
        sta $2F                    ; FD07 85 2F   
        cpy #$80                   ; FD09 C0 80   
        rts                        ; FD0B 60      
CIN:
        jmp ($0038)                ; FD0C 6C 38 00
CIN1:
        .byte $4C,$02,$FB                             ; FD0F |L.{|
LFD12:
        txa                        ; FD12 8A      
        beq LFD7C                  ; FD13 F0 67   
        jmp LF798                  ; FD15 4C 98 F7
LFD18:
        dex                        ; FD18 CA      
        jsr LFBB2                  ; FD19 20 B2 FB
        jsr LFC18                  ; FD1C 20 18 FC
        jsr LFBB2                  ; FD1F 20 B2 FB
        jmp LFD7C                  ; FD22 4C 7C FD
LFD25:
        jsr LFBB2                  ; FD25 20 B2 FB
        jsr LFB25                  ; FD28 20 25 FB
        jsr LFD38                  ; FD2B 20 38 FD
        bne LFD7C                  ; FD2E D0 4C   
        jmp LFD3D                  ; FD30 4C 3D FD
        .byte $FF,$FF,$4C,$0C,$FD                     ; FD33 |..L.}|
LFD38:
        jsr LFBB2                  ; FD38 20 B2 FB
        inx                        ; FD3B E8      
        rts                        ; FD3C 60      
LFD3D:
        cmp #$88                   ; FD3D C9 88   
        beq LFD12                  ; FD3F F0 D1    ; laco (volta)
        cmp #$95                   ; FD41 C9 95   
        beq LFD25                  ; FD43 F0 E0    ; laco (volta)
        cmp #$F0                   ; FD45 C9 F0    ; "p" (c/ bit 7)
        beq LFD58                  ; FD47 F0 0F   
        cmp #$F1                   ; FD49 C9 F1    ; "q" (c/ bit 7)
        beq LFD58                  ; FD4B F0 0B   
        cmp #$98                   ; FD4D C9 98   
        beq LFD64                  ; FD4F F0 13   
        jmp LEF7E                  ; FD51 4C 7E EF
LFD54:
        bne LFD5B                  ; FD54 D0 05   
        beq LFD64                  ; FD56 F0 0C   
LFD58:
        jsr LFBB2                  ; FD58 20 B2 FB
LFD5B:
        jsr COUT                   ; FD5B 20 ED FD
        jsr LFBB2                  ; FD5E 20 B2 FB
        jmp LFD7C                  ; FD61 4C 7C FD
LFD64:
        jsr LFC2D                  ; FD64 20 2D FC
GETLNZ:
        jsr CROUT                  ; FD67 20 8E FD
GETLN:
        lda $33                    ; FD6A A5 33   
        jsr COUT                   ; FD6C 20 ED FD
GETLN1:
        lda #$A0                   ; FD6F A9 A0    ; " " (c/ bit 7)
        ldx #$00                   ; FD71 A2 00   
LFD73:
        sta BUFIN,x                ; FD73 9D 00 02
        inx                        ; FD76 E8      
        bne LFD73                  ; FD77 D0 FA    ; laco (volta)
        jsr LFBB2                  ; FD79 20 B2 FB
LFD7C:
        jsr LFC33                  ; FD7C 20 33 FC
        jmp LEFA2                  ; FD7F 4C A2 EF
LFD82:
        cmp #$8D                   ; FD82 C9 8D   
        bne LFD3D                  ; FD84 D0 B7    ; laco (volta)
        sta BUFIN,x                ; FD86 9D 00 02
        nop                        ; FD89 EA      
        nop                        ; FD8A EA      
CROUT1:
        jsr LFF86                  ; FD8B 20 86 FF
CROUT:
        lda #$8D                   ; FD8E A9 8D   
        bne COUT                   ; FD90 D0 5B   
LFD92:
        ldy $3D                    ; FD92 A4 3D   
        ldx $3C                    ; FD94 A6 3C   
LFD96:
        jsr CROUT                  ; FD96 20 8E FD
        jsr LF940                  ; FD99 20 40 F9
        ldy #$00                   ; FD9C A0 00   
        lda #$AD                   ; FD9E A9 AD    ; "-" (c/ bit 7)
        jmp COUT                   ; FDA0 4C ED FD
LFDA3:
        lda $3C                    ; FDA3 A5 3C   
        ora #$07                   ; FDA5 09 07   
        sta $3E                    ; FDA7 85 3E   
        lda $3D                    ; FDA9 A5 3D   
        sta $3F                    ; FDAB 85 3F   
LFDAD:
        lda $3C                    ; FDAD A5 3C   
        and #$07                   ; FDAF 29 07   
        bne LFDB6                  ; FDB1 D0 03   
LFDB3:
        jsr LFD92                  ; FDB3 20 92 FD
LFDB6:
        lda #$A0                   ; FDB6 A9 A0    ; " " (c/ bit 7)
        jsr COUT                   ; FDB8 20 ED FD
        lda ($3C),y                ; FDBB B1 3C   
        jsr PRBYTE                 ; FDBD 20 DA FD
        jsr LFCBA                  ; FDC0 20 BA FC
        bcc LFDAD                  ; FDC3 90 E8    ; laco (volta)
        rts                        ; FDC5 60      
LFDC6:
        lsr a                      ; FDC6 4A      
        bcc LFDB3                  ; FDC7 90 EA    ; laco (volta)
        lsr a                      ; FDC9 4A      
LFDCA:
        lsr a                      ; FDCA 4A      
        lda $3E                    ; FDCB A5 3E   
        bcc LFDD1                  ; FDCD 90 02   
        eor #$FF                   ; FDCF 49 FF   
LFDD1:
        adc $3C                    ; FDD1 65 3C   
        pha                        ; FDD3 48      
        lda #$BD                   ; FDD4 A9 BD    ; "=" (c/ bit 7)
        jsr COUT                   ; FDD6 20 ED FD
        pla                        ; FDD9 68      
PRBYTE:
        pha                        ; FDDA 48      
        lsr a                      ; FDDB 4A      
        lsr a                      ; FDDC 4A      
        lsr a                      ; FDDD 4A      
        lsr a                      ; FDDE 4A      
        jsr LFDE5                  ; FDDF 20 E5 FD
        pla                        ; FDE2 68      
PRHEX:
        and #$0F                   ; FDE3 29 0F   
LFDE5:
        ora #$B0                   ; FDE5 09 B0    ; "0" (c/ bit 7)
        cmp #$BA                   ; FDE7 C9 BA    ; ":" (c/ bit 7)
        bcc COUT                   ; FDE9 90 02   
        adc #$06                   ; FDEB 69 06   
COUT:
        jmp ($0036)                ; FDED 6C 36 00
COUT1:
        .byte $4C,$A6,$F1,$A0,$CF,$CB,$A0,$D7         ; FDF0 |L&q OK W|
        .byte $C1,$C9,$D4,$99,$EC,$AD,$ED,$FF         ; FDF8 |AIT.l-m.|
LFE00:
        dec $34                    ; FE00 C6 34   
        beq LFDA3                  ; FE02 F0 9F    ; laco (volta)
        dex                        ; FE04 CA      
        bne LFE1D                  ; FE05 D0 16   
        cmp #$BA                   ; FE07 C9 BA    ; ":" (c/ bit 7)
        bne LFDC6                  ; FE09 D0 BB    ; laco (volta)
        sta $31                    ; FE0B 85 31   
        lda $3E                    ; FE0D A5 3E   
        sta ($40),y                ; FE0F 91 40   
        inc $40                    ; FE11 E6 40   
        bne LFE17                  ; FE13 D0 02   
        inc $41                    ; FE15 E6 41   
LFE17:
        rts                        ; FE17 60      
        .byte $A4,$34,$B9,$FF,$01                     ; FE18 |$49..|
LFE1D:
        sta $31                    ; FE1D 85 31   
        rts                        ; FE1F 60      
        ldx #$01                   ; FE20 A2 01   
LFE22:
        lda $3E,x                  ; FE22 B5 3E   
        sta $42,x                  ; FE24 95 42   
        sta $44,x                  ; FE26 95 44   
        dex                        ; FE28 CA      
        bpl LFE22                  ; FE29 10 F7    ; laco (volta)
        rts                        ; FE2B 60      
LFE2C:
        lda ($3C),y                ; FE2C B1 3C   
        sta ($42),y                ; FE2E 91 42   
        jsr LFCB4                  ; FE30 20 B4 FC
        bcc LFE2C                  ; FE33 90 F7    ; laco (volta)
        rts                        ; FE35 60      
LFE36:
        lda ($3C),y                ; FE36 B1 3C   
        cmp ($42),y                ; FE38 D1 42   
        beq LFE58                  ; FE3A F0 1C   
        jsr LFD92                  ; FE3C 20 92 FD
        lda ($3C),y                ; FE3F B1 3C   
        jsr PRBYTE                 ; FE41 20 DA FD
        lda #$A0                   ; FE44 A9 A0    ; " " (c/ bit 7)
        jsr COUT                   ; FE46 20 ED FD
        lda #$A8                   ; FE49 A9 A8    ; "(" (c/ bit 7)
        jsr COUT                   ; FE4B 20 ED FD
        lda ($42),y                ; FE4E B1 42   
        jsr PRBYTE                 ; FE50 20 DA FD
        lda #$A9                   ; FE53 A9 A9    ; ")" (c/ bit 7)
        jsr COUT                   ; FE55 20 ED FD
LFE58:
        jsr LFCB4                  ; FE58 20 B4 FC
        bcc LFE36                  ; FE5B 90 D9    ; laco (volta)
        rts                        ; FE5D 60      
        jsr LFE75                  ; FE5E 20 75 FE
        lda #$14                   ; FE61 A9 14   
LFE63:
        pha                        ; FE63 48      
        jsr LF8D0                  ; FE64 20 D0 F8
        jsr LF953                  ; FE67 20 53 F9
        sta $3A                    ; FE6A 85 3A   
        sty $3B                    ; FE6C 84 3B   
        pla                        ; FE6E 68      
        sec                        ; FE6F 38      
        sbc #$01                   ; FE70 E9 01   
        bne LFE63                  ; FE72 D0 EF    ; laco (volta)
        rts                        ; FE74 60      
LFE75:
        txa                        ; FE75 8A      
        beq LFE7F                  ; FE76 F0 07   
LFE78:
        lda $3C,x                  ; FE78 B5 3C   
        sta $3A,x                  ; FE7A 95 3A   
        dex                        ; FE7C CA      
        bpl LFE78                  ; FE7D 10 F9    ; laco (volta)
LFE7F:
        rts                        ; FE7F 60      
SETINV:
        .byte $A0,$7F,$D0,$02                         ; FE80 | .P.|
SETNORM:
        ldy #$00                   ; FE84 A0 00   
        sty $32                    ; FE86 84 32   
        rts                        ; FE88 60      
SETKBD:
        lda #$00                   ; FE89 A9 00   
        sta $3E                    ; FE8B 85 3E   
        ldx #$38                   ; FE8D A2 38    ; "8"
        ldy #$0F                   ; FE8F A0 0F   
        bne LFE9B                  ; FE91 D0 08   
SETVID:
        lda #$00                   ; FE93 A9 00   
        sta $3E                    ; FE95 85 3E   
        ldx #$36                   ; FE97 A2 36    ; "6"
        ldy #$F0                   ; FE99 A0 F0    ; "p" (c/ bit 7)
LFE9B:
        lda $3E                    ; FE9B A5 3E   
        and #$0F                   ; FE9D 29 0F   
        beq LFEA7                  ; FE9F F0 06   
        ora #$98                   ; FEA1 09 98   
        ldy #$00                   ; FEA3 A0 00   
        beq LFEA9                  ; FEA5 F0 02   
LFEA7:
        lda #$FD                   ; FEA7 A9 FD    ; "}" (c/ bit 7)
LFEA9:
        sty $00,x                  ; FEA9 94 00   
        sta $01,x                  ; FEAB 95 01   
        rts                        ; FEAD 60      
        .byte $EA,$EA,$4C,$D0,$C2,$4C,$D3,$C2         ; FEAE |jjLPBLSB|
        .byte $20,$75,$FE,$20,$3F,$FF,$6C,$3A         ; FEB6 | u~ ?.l:|
        .byte $00,$4C,$CC,$FA,$60,$EA,$60,$C1         ; FEBE |.LLz`j`A|
        .byte $D8,$D9,$D0,$D3,$4C,$F8,$03             ; FEC6 |XYPSLx.|
LFECD:
        lda #$40                   ; FECD A9 40    ; "@"
        jsr LFCC9                  ; FECF 20 C9 FC
        ldy #$27                   ; FED2 A0 27    ; "'"
LFED4:
        ldx #$00                   ; FED4 A2 00   
        eor ($3C,x)                ; FED6 41 3C   
        pha                        ; FED8 48      
        lda ($3C,x)                ; FED9 A1 3C   
        jsr LFEED                  ; FEDB 20 ED FE
        jsr LFCBA                  ; FEDE 20 BA FC
        ldy #$1D                   ; FEE1 A0 1D   
        pla                        ; FEE3 68      
        bcc LFED4                  ; FEE4 90 EE    ; laco (volta)
        ldy #$22                   ; FEE6 A0 22    ; """
        jsr LFEED                  ; FEE8 20 ED FE
        beq BELL                   ; FEEB F0 4D   
LFEED:
        ldx #$10                   ; FEED A2 10   
LFEEF:
        asl a                      ; FEEF 0A      
        jsr LFCD6                  ; FEF0 20 D6 FC
        bne LFEEF                  ; FEF3 D0 FA    ; laco (volta)
        rts                        ; FEF5 60      
        .byte $20,$00,$FE,$68,$68,$D0,$64             ; FEF6 | .~hhPd|
LFEFD:
        jsr LFCFA                  ; FEFD 20 FA FC
        lda #$16                   ; FF00 A9 16   
LFF02:
        jsr LFCC9                  ; FF02 20 C9 FC
        sta $2E                    ; FF05 85 2E   
        jsr LFCFA                  ; FF07 20 FA FC
LFF0A:
        ldy #$24                   ; FF0A A0 24    ; "$"
        jsr LFCFD                  ; FF0C 20 FD FC
        bcs LFF0A                  ; FF0F B0 F9    ; laco (volta)
        jsr LFCFD                  ; FF11 20 FD FC
        ldy #$3B                   ; FF14 A0 3B    ; ";"
LFF16:
        jsr LFCEC                  ; FF16 20 EC FC
        sta ($3C,x)                ; FF19 81 3C   
        eor $2E                    ; FF1B 45 2E   
        sta $2E                    ; FF1D 85 2E   
        jsr LFCBA                  ; FF1F 20 BA FC
        ldy #$35                   ; FF22 A0 35    ; "5"
        bcc LFF16                  ; FF24 90 F0    ; laco (volta)
        jsr LFCEC                  ; FF26 20 EC FC
        cmp $2E                    ; FF29 C5 2E   
        beq BELL                   ; FF2B F0 0D   
PRERR:
        lda #$C5                   ; FF2D A9 C5    ; "E" (c/ bit 7)
        jsr COUT                   ; FF2F 20 ED FD
        lda #$D2                   ; FF32 A9 D2    ; "R" (c/ bit 7)
        jsr COUT                   ; FF34 20 ED FD
        jsr COUT                   ; FF37 20 ED FD
BELL:
        lda #$87                   ; FF3A A9 87   
        jmp COUT                   ; FF3C 4C ED FD
IORESTORE:
        .byte $AD,$F3,$07,$48,$A5,$45,$4C,$3A         ; FF3F |-s.H%EL:|
        .byte $FC,$EA,$EA                             ; FF47 ||jj|
IOSAVE:
        .byte $4C,$9D,$FB                             ; FF4A |L.{|
LFF4D:
        sty $07F2                  ; FF4D 8C F2 07
        php                        ; FF50 08      
        pla                        ; FF51 68      
        sta $07F3                  ; FF52 8D F3 07
        tsx                        ; FF55 BA      
        stx $07F4                  ; FF56 8E F4 07
        cld                        ; FF59 D8      
        rts                        ; FF5A 60      
        .byte $FF,$FF                                 ; FF5B |..|
LFF5D:
        cld                        ; FF5D D8      
        jsr BELL                   ; FF5E 20 3A FF
        lda #$C0                   ; FF61 A9 C0    ; "@" (c/ bit 7)
        sta $33                    ; FF63 85 33   
        jsr GETLNZ                 ; FF65 20 67 FD
        jmp LFF6C                  ; FF68 4C 6C FF
        .byte $4C                                     ; FF6B |L|
LFF6C:
        jsr LEEE9                  ; FF6C 20 E9 EE
LFF6F:
        jsr GETNUM                 ; FF6F 20 AA FF
        sty $34                    ; FF72 84 34   
        ldy #$17                   ; FF74 A0 17   
LFF76:
        dey                        ; FF76 88      
        bmi LFF5D                  ; FF77 30 E4    ; laco (volta)
        cmp CHRTBL,y               ; FF79 D9 CA FF
        bne LFF76                  ; FF7C D0 F8    ; laco (volta)
        jsr LEE88                  ; FF7E 20 88 EE
        ldy $34                    ; FF81 A4 34   
        jmp LFF6F                  ; FF83 4C 6F FF
LFF86:
        jsr LFC99                  ; FF86 20 99 FC
        jsr LF65D                  ; FF89 20 5D F6
        rts                        ; FF8C 60      
LFF8D:
        ldx #$03                   ; FF8D A2 03   
        asl a                      ; FF8F 0A      
        asl a                      ; FF90 0A      
        asl a                      ; FF91 0A      
        asl a                      ; FF92 0A      
LFF93:
        asl a                      ; FF93 0A      
        rol $3E                    ; FF94 26 3E   
        rol $3F                    ; FF96 26 3F   
        dex                        ; FF98 CA      
        bpl LFF93                  ; FF99 10 F8    ; laco (volta)
LFF9B:
        lda $31                    ; FF9B A5 31   
        bne LFFA5                  ; FF9D D0 06   
        lda $3F,x                  ; FF9F B5 3F   
        sta $3D,x                  ; FFA1 95 3D   
        sta $41,x                  ; FFA3 95 41   
LFFA5:
        inx                        ; FFA5 E8      
        beq LFF9B                  ; FFA6 F0 F3    ; laco (volta)
        bne LFFB0                  ; FFA8 D0 06   
GETNUM:
        ldx #$00                   ; FFAA A2 00   
        stx $3E                    ; FFAC 86 3E   
        stx $3F                    ; FFAE 86 3F   
LFFB0:
        lda BUFIN,y                ; FFB0 B9 00 02
        iny                        ; FFB3 C8      
        eor #$B0                   ; FFB4 49 B0    ; "0" (c/ bit 7)
        cmp #$0A                   ; FFB6 C9 0A   
        bcc LFF8D                  ; FFB8 90 D3    ; laco (volta)
        adc #$88                   ; FFBA 69 88   
        cmp #$FA                   ; FFBC C9 FA    ; "z" (c/ bit 7)
        bcs LFF8D                  ; FFBE B0 CD    ; laco (volta)
        rts                        ; FFC0 60      
LFFC1:
        inc a:$00FB                ; FFC1 EE FB 00
        bne LFFC9                  ; FFC4 D0 03   
        inc a:$00FC                ; FFC6 EE FC 00
LFFC9:
        rts                        ; FFC9 60      
CHRTBL:
        .byte $BC,$B2,$BE,$B2,$EF,$C4,$B2,$A9         ; FFCA |<2>2oD2)|
        .byte $BB,$A6,$A4,$06,$95,$07,$02,$05         ; FFD2 |;&$.....|
        .byte $F0,$00,$EB,$93,$A7,$C6,$99,$B2         ; FFDA |p.k.'F.2|
        .byte $C9,$BE,$C1,$35,$8C,$C3,$96,$AF         ; FFE2 |I>A5.C./|
        .byte $17,$17,$2B,$1F,$83,$7F,$5D,$CC         ; FFEA |..+...]L|
        .byte $B5,$FC,$17,$17,$F5,$03,$5D,$FF         ; FFF2 |5|..u.].|
        .byte $FB,$03,$62,$FA,$40,$FA                 ; FFFA |{.bz@z|
