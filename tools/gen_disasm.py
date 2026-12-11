#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""gen_disasm.py - gerador de desmontagem comentada (ca65) para ROMs 6502 de 16 KB em $C000.

Uso:  gen_disasm.py ROM spec.py saida.s [--report rel.txt]

A desmontagem e feita por rastreio do fluxo de controle (vetores + sementes da spec);
o que nao e alcancado e tratado como dados, conforme as tabelas da spec.
O resultado e SEMPRE remontavel (ca65 + ld65, ver Makefile) e deve ser byte-identico a ROM.
"""
import sys, importlib.util, collections
from a6502 import decode, OPS, TERMINATORS

BASE = 0xC000

def load_spec(path):
    s = importlib.util.spec_from_file_location('spec', path); m = importlib.util.module_from_spec(s); s.loader.exec_module(m); return m

def trace(rom, seeds, stops=()):
    code = {}          # addr -> (mn, mode, n, v)
    covered = set()
    q = list(seeds); conflicts = []
    while q:
        pc = q.pop()
        while BASE <= pc < BASE + len(rom):
            if pc in code: break
            d = decode(rom, BASE, pc)
            if not d: break
            if any((pc + i) in covered for i in range(d[2])):
                conflicts.append(pc); break
            code[pc] = d
            for i in range(d[2]): covered.add(pc + i)
            mn, mode, n, v = d
            if mode == 'rel': q.append(v)
            if mn == 'JSR' and BASE <= v < BASE + len(rom): q.append(v)
            if mn == 'JMP' and mode == 'abs' and BASE <= v < BASE + len(rom): q.append(v)
            if mn in TERMINATORS: break
            if pc + n in stops: break
            pc += n
    return code, covered, conflicts

def hx(v, w=4): return ('$%0' + str(w) + 'X') % v

def run(romfile, specfile, outfile, report=None):
    rom = open(romfile, 'rb').read(); sp = load_spec(specfile)
    END = BASE + len(rom)
    # --- sementes
    seeds = [int.from_bytes(rom[0x3FFA+i:0x3FFC+i], 'little') for i in (0, 2, 4)]
    seeds += list(getattr(sp, 'SEEDS', []))
    tables = list(getattr(sp, 'TABLES', []))      # dict(start,end,kind,[minus1])
    for t in tables:
        if t['kind'] == 'math':
            for a in range(t['start'], t['end'], 3):
                w = (rom[a-BASE+1] | (rom[a-BASE+2] << 8)) + 1
                seeds.append(w & 0xFFFF)
        if t['kind'] in ('words', 'words-1'):
            for a in range(t['start'], t['end'], 2):
                w = rom[a-BASE] | (rom[a-BASE+1] << 8)
                if t['kind'] == 'words-1': w += 1
                if t.get('code', True): seeds.append(w & 0xFFFF)
    code, covered, conflicts = trace(rom, seeds)
    labels = dict(getattr(sp, 'LABELS', {}))
    # --- mapa de itens
    kinds = {}   # addr -> (kind,end)
    for t in tables:
        for a in range(t['start'], t['end']): kinds[a] = t
    items = {}   # inicio de item -> ('code'|'data'...)
    for a in code: items[a] = 'code'
    # --- alvos para rotulos automaticos
    refs = collections.Counter()
    for a, (mn, mode, n, v) in code.items():
        if mode == 'rel' or mn in ('JSR', 'JMP'): refs[v] += 1
    # dados: fronteiras = cada rotulo nomeado + inicio de tabelas + fim de codigo
    def item_starts():
        s = set(code)
        for t in tables: s.add(t['start'])
        s |= {a for a in labels if BASE <= a < END}
        return s
    # operandos abs->ROM que apontam para fronteira
    starts0 = item_starts()
    auto = {}
    for a, (mn, mode, n, v) in code.items():
        if mode in ('abs', 'abx', 'aby', 'ind') or mn in ('JSR', 'JMP'):
            if BASE <= v < END and v in code: refs[v] += 1
            elif BASE <= v < END and v in starts0: refs[v] += 1
        elif mode == 'rel': pass
    for a in range(BASE, END):
        if refs[a] and a not in labels and (a in code or a in starts0):
            auto[a] = 'L%04X' % a
    labels_all = dict(auto); labels_all.update(labels)
    # --- equates
    EQ = dict(getattr(sp, 'EQUATES', {}))     # nome -> (valor, comentario)
    zpname = {v[0]: k for k, v in EQ.items() if v[0] < 0x100}
    ioname = {v[0]: k for k, v in EQ.items() if v[0] >= 0x200 and v[0] < BASE or (BASE <= v[0] < 0xC100 and False)}
    ioname = {v[0]: k for k, v in EQ.items() if 0xC000 <= v[0] < 0xC100}
    memname = {v[0]: k for k, v in EQ.items() if 0x100 <= v[0] < 0xC000}
    IOC = getattr(sp, 'IO_COMMENTS', {})
    COM = getattr(sp, 'COMMENTS', {})
    ROUT = getattr(sp, 'ROUTINES', {})
    SECT = getattr(sp, 'SECTIONS', {})
    # entradas que caem no meio de uma instrucao (truque BIT/skip): aliases
    start_of = {}
    for a0, d0 in code.items():
        for i in range(1, d0[2]): start_of[a0 + i] = a0
    aliases = {}
    for tgt, cnt in list(refs.items()):
        if tgt in start_of and tgt not in code and tgt not in labels:
            base_a = start_of[tgt]
            if base_a not in labels_all: labels_all[base_a] = 'L%04X' % base_a
            aliases[tgt] = (labels_all[base_a], tgt - base_a)
            labels_all[tgt] = 'L%04X' % tgt
    for tgt, nm in list(labels.items()):
        if tgt in start_of and tgt not in code:
            base_a = start_of[tgt]
            if base_a not in labels_all: labels_all[base_a] = 'L%04X' % base_a
            aliases[tgt] = (labels_all[base_a], tgt - base_a)
            labels_all[tgt] = nm
    out = []
    w = out.append
    w('; ' + '=' * 76)
    for l in getattr(sp, 'HEADER', []): w('; ' + l)
    w('; ' + '=' * 76)
    w('        .setcpu "6502"')
    w('        .feature labels_without_colons')
    w('')
    w('; ---- Enderecos conhecidos (page zero, vetores, chaves de E/S) ----')
    for k, (v, c) in sorted(EQ.items(), key=lambda kv: kv[1][0]):
        w('%-12s = %-6s ; %s' % (k, hx(v, 4 if v > 255 else 2), c))
    w('')
    if aliases:
        w('; ---- Entradas no meio de instrucao (truque "BIT": o mesmo byte e operando de uma e opcode de outra) ----')
        for t_, (b_, o_) in sorted(aliases.items()): w('%-12s = %s+%d' % (labels_all.get(t_, 'L%04X' % t_), b_, o_))
        w('')
    w('        .org $C000')
    w('')
    def sym(v, mode, mn):
        if mode in ('imm',): return None
        if mode == 'rel' or mn in ('JSR', 'JMP') or mode in ('abs', 'abx', 'aby', 'ind'):
            if v in labels_all: return labels_all[v]
            if 0xC000 <= v < 0xC100 and v in ioname: return ioname[v]
            if v in memname and v < 0xC000: return memname[v]
            if v < 0x100 and v in zpname: return zpname[v]
        else:
            if v in zpname: return zpname[v]
        return None
    def fmt(a, d):
        mn, mode, n, v = d; mn = mn.lower()
        s = sym(v, mode, mn.upper()) if v is not None else None
        def val(w2): return s if s else hx(v, w2)
        pre = ''
        if mode in ('abx', 'aby', 'abs') and v < 0x100 and mn not in ('jsr', 'jmp'): pre = 'a:'
        if mode == 'imp': return mn
        if mode == 'acc': return mn + ' a'
        if mode == 'imm':
            return '%s #$%02X' % (mn, v)
        if mode == 'rel': return '%s %s' % (mn, val(4))
        if mode in ('zp',): return '%s %s' % (mn, val(2))
        if mode == 'zpx': return '%s %s,x' % (mn, val(2))
        if mode == 'zpy': return '%s %s,y' % (mn, val(2))
        if mode == 'abs': return '%s %s%s' % (mn, pre, val(4))
        if mode == 'abx': return '%s %s%s,x' % (mn, pre, val(4))
        if mode == 'aby': return '%s %s%s,y' % (mn, pre, val(4))
        if mode == 'ind': return '%s (%s)' % (mn, val(4))
        if mode == 'izx': return '%s (%s,x)' % (mn, val(2))
        if mode == 'izy': return '%s (%s),y' % (mn, val(2))
    def auto_comment(a, d):
        mn, mode, n, v = d
        c = []
        if mode == 'imm' and 0x20 <= (v & 0x7F) < 0x7F and mn in ('LDA', 'CMP', 'LDX', 'LDY', 'CPX', 'CPY', 'AND', 'ORA', 'EOR', 'ADC', 'SBC'):
            if v >= 0x80: c.append('"%s" (c/ bit 7)' % chr(v & 0x7F))
            else: c.append('"%s"' % chr(v))
        if mode in ('abs', 'abx', 'aby') and 0xC000 <= v < 0xC100:
            rw = 'escrita' if mn in ('STA', 'STX', 'STY') else 'leitura'
            c.append('E/S $%04X (%s): %s' % (v, rw, IOC.get(v & 0xFFF0 if (v & 0xF0) in (0x00,0x10,0x20,0x30,0x60,0x70,0x80) else v, IOC.get(v, ''))))
        if mode == 'abs' and mn in ('JSR', 'JMP') and v in ROUT: c.append(ROUT[v][0] if isinstance(ROUT[v], tuple) else ROUT[v])
        if mode == 'rel' and v <= a: c.append('laco (volta)')
        return c
    # --- varredura sequencial
    a = BASE
    stat = collections.Counter()
    while a < END:
        if a in SECT:
            w(''); w('; ' + '-' * 76); w('; ' + SECT[a]); w('; ' + '-' * 76)
        if a in ROUT and (a in code or a in kinds):
            r = ROUT[a]; title, desc = (r if isinstance(r, tuple) else (r, ''))
            w('')
            w('; ' + '.' * 76)
            w('; %s' % title)
            for l in (desc.split('\n') if desc else []): w('; ' + l)
            w('; ' + '.' * 76)
        if a in labels_all and not (a in code and False):
            w('%s:' % labels_all[a]); 
        if a in code:
            d = code[a]; ins = fmt(a, d)
            raw = ' '.join('%02X' % rom[a - BASE + i] for i in range(d[2]))
            cm = auto_comment(a, d)
            if a in COM: cm.insert(0, COM[a])
            tail = ('; %04X %-8s' % (a, raw)) + ((' ; ' + ' | '.join(cm)) if cm else '')
            w('        %-26s %s' % (ins, tail))
            a += d[2]; stat['code'] += d[2]; continue
        # dados
        t = kinds.get(a)
        if t and t['start'] == a:
            end = t['end']; kind = t['kind']
        else:
            # ate o proximo inicio de item/rotulo/codigo
            end = a + 1
            while end < END and end not in code and end not in labels_all and end not in kinds and end not in SECT and end not in ROUT: end += 1
            kind = 'bytes'
        # corta em rotulos internos
        cuts = sorted(x for x in labels_all if a < x < end)
        segs = []; p = a
        for x in cuts + [end]:
            segs.append((p, x)); p = x
        for si, (s0, s1) in enumerate(segs):
            if si > 0 and s0 in labels_all: w('%s:' % labels_all[s0])
            if s0 in COM and s0 != a: w('        ; ' + COM[s0])
            if kind == 'ftext':
                # textos terminados por caractere com bit 7 ligado (palavras-chave, mensagens)
                cur = []; st = s0
                def flush(cur, st, p):
                    parts = []
                    body = ''.join(chr(c & 0x7F) for c in cur)
                    if all(0x20 <= (c & 0x7F) < 0x7F for c in cur) and (cur[-1] & 0x80) and not any(c & 0x80 for c in cur[:-1]):
                        head = body[:-1]; last = body[-1]
                        lastlit = ("'%s'" % last) if last != "'" else '$27'
                        txt = ('"%s", ' % head.replace('"', '" ,$22, "')) if head else ''
                        w('        .byte %s%s|$80      ; %04X "%s"' % (txt, lastlit, st, body))
                    else:
                        w('        .byte %s ; %04X' % (','.join('$%02X' % c for c in cur), st))
                for p in range(s0, s1):
                    c = rom[p - BASE]; cur.append(c)
                    if c & 0x80 or c < 0x20 or p == s1 - 1:
                        flush(cur, st, p); cur = []; st = p + 1
                stat['data'] += s1 - s0
            elif kind == 'text':
                for p in range(s0, s1, 16):
                    q = min(p + 16, s1); bs = rom[p - BASE:q - BASE]
                    w('        .byte %-47s ; %04X |%s|' % (','.join('$%02X' % c for c in bs), p, ''.join(chr(c & 0x7F) if 0x20 <= (c & 0x7F) < 0x7F else '.' for c in bs)))
                stat['data'] += s1 - s0
            elif kind == 'math' and (s1 - s0) % 3 == 0:
                for p in range(s0, s1, 3):
                    pr = rom[p - BASE]; wv = rom[p - BASE + 1] | (rom[p - BASE + 2] << 8)
                    ex = labels_all.get(wv + 1)
                    w('        .byte $%02X                                ; %04X prioridade do operador' % (pr, p))
                    w('        .word %-12s ; %04X -> %s' % (('%s-1' % ex) if ex else hx(wv), p + 1, ex or hx(wv + 1)))
                stat['words'] += s1 - s0
            elif kind in ('words', 'words-1') and (s1 - s0) % 2 == 0:
                for p in range(s0, s1, 2):
                    wv = rom[p - BASE] | (rom[p - BASE + 1] << 8); tgt = wv + (1 if kind == 'words-1' else 0)
                    nm = labels_all.get(tgt) or ROUT.get(tgt)
                    nm = nm[0].split(' ')[0] if isinstance(nm, tuple) else nm
                    ex = labels_all.get(tgt)
                    e = ('%s-1' % ex) if (ex and kind == 'words-1') else (ex if ex else hx(wv))
                    cm = ''
                    if ex: cm = ' ; -> %s' % ex
                    elif tgt in code: cm = ' ; -> %s' % hx(tgt)
                    w('        .word %-12s %s%s' % (e, '; %04X: %02X %02X' % (p, rom[p-BASE], rom[p-BASE+1]), cm))
                stat['words'] += s1 - s0
            else:
                for p in range(s0, s1, 8):
                    q = min(p + 8, s1); bs = rom[p - BASE:q - BASE]
                    asc = ''.join(chr(c & 0x7F) if 0x20 <= (c & 0x7F) < 0x7F else '.' for c in bs)
                    if all(c == 0xFF for c in bs) and len(bs) == 8 and kind == 'bytes':
                        pass
                    w('        .byte %-39s ; %04X |%s|' % (','.join('$%02X' % c for c in bs), p, asc))
                stat['data'] += s1 - s0
        a = end
    open(outfile, 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    rep = ['codigo: %d bytes (%.1f%%); tabelas de enderecos: %d; dados: %d; conflitos de rastreio: %d' % (stat['code'], 100*stat['code']/len(rom), stat['words'], stat['data'], len(conflicts))]
    rep += ['conflito em %04X' % c for c in conflicts]
    if report: open(report, 'w').write('\n'.join(rep) + '\n')
    print(rep[0])

if __name__ == '__main__':
    args = sys.argv[1:]
    rep = None
    if '--report' in args:
        i = args.index('--report'); rep = args[i+1]; del args[i:i+2]
    run(args[0], args[1], args[2], rep)
