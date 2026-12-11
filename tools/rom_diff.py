#!/usr/bin/env python3
"""Compara duas ROMs de 16 KB e lista as regioes diferentes (lacunas > 16 bytes separam regioes)."""
import sys
a = open(sys.argv[1], 'rb').read(); b = open(sys.argv[2], 'rb').read()
d = [i for i in range(min(len(a), len(b))) if a[i] != b[i]]
print('bytes diferentes: %d de %d (%.1f%% iguais)' % (len(d), len(a), 100 * (1 - len(d) / len(a))))
cl = []; s = p = d[0]
for i in d[1:]:
    if i - p > 16: cl.append((s, p)); s = i
    p = i
cl.append((s, p))
asc = lambda x: ''.join(chr(c & 0x7f) if 32 <= (c & 0x7f) < 127 else '.' for c in x)
for s, e in cl:
    n = sum(1 for i in d if s <= i <= e)
    print('%04X-%04X  %3d bytes diferentes | A: %-40s | B: %s' % (0xC000 + s, 0xC000 + e, n, asc(a[s:e+1])[:40], asc(b[s:e+1])[:40]))
