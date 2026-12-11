#!/usr/bin/env python3
"""a6502 - tabela de opcodes 6502 (NMOS, so instrucoes oficiais) e utilidades.
Usada pelo gerador de desmontagem (gen_disasm.py)."""
# modo: imp, acc, imm, zp, zpx, zpy, abs, abx, aby, ind, izx, izy, rel
MODES = {'imp':1,'acc':1,'imm':2,'zp':2,'zpx':2,'zpy':2,'abs':3,'abx':3,'aby':3,'ind':3,'izx':2,'izy':2,'rel':2}
OPS = {}
def _a(op, mn, mode): OPS[op] = (mn, mode)
_grp = {
 'ORA':0x01,'AND':0x21,'EOR':0x41,'ADC':0x61,'STA':0x81,'LDA':0xA1,'CMP':0xC1,'SBC':0xE1}
for mn, b in _grp.items():
    for off, m in ((0x09,'imm'),(0x05,'zp'),(0x15,'zpx'),(0x0D,'abs'),(0x1D,'abx'),(0x19,'aby'),(0x01,'izx'),(0x11,'izy')):
        if mn == 'STA' and m == 'imm': continue
        _a(b - 0x01 + off, mn, m)
for mn, b in (('ASL',0x00),('ROL',0x20),('LSR',0x40),('ROR',0x60)):
    _a(b+0x0A,mn,'acc'); _a(b+0x06,mn,'zp'); _a(b+0x16,mn,'zpx'); _a(b+0x0E,mn,'abs'); _a(b+0x1E,mn,'abx')
_a(0x86,'STX','zp'); _a(0x96,'STX','zpy'); _a(0x8E,'STX','abs')
_a(0xA2,'LDX','imm'); _a(0xA6,'LDX','zp'); _a(0xB6,'LDX','zpy'); _a(0xAE,'LDX','abs'); _a(0xBE,'LDX','aby')
_a(0xC6,'DEC','zp'); _a(0xD6,'DEC','zpx'); _a(0xCE,'DEC','abs'); _a(0xDE,'DEC','abx')
_a(0xE6,'INC','zp'); _a(0xF6,'INC','zpx'); _a(0xEE,'INC','abs'); _a(0xFE,'INC','abx')
_a(0x84,'STY','zp'); _a(0x94,'STY','zpx'); _a(0x8C,'STY','abs')
_a(0xA0,'LDY','imm'); _a(0xA4,'LDY','zp'); _a(0xB4,'LDY','zpx'); _a(0xAC,'LDY','abs'); _a(0xBC,'LDY','abx')
_a(0xC0,'CPY','imm'); _a(0xC4,'CPY','zp'); _a(0xCC,'CPY','abs')
_a(0xE0,'CPX','imm'); _a(0xE4,'CPX','zp'); _a(0xEC,'CPX','abs')
_a(0x24,'BIT','zp'); _a(0x2C,'BIT','abs')
for op, mn in ((0x10,'BPL'),(0x30,'BMI'),(0x50,'BVC'),(0x70,'BVS'),(0x90,'BCC'),(0xB0,'BCS'),(0xD0,'BNE'),(0xF0,'BEQ')): _a(op,mn,'rel')
_a(0x4C,'JMP','abs'); _a(0x6C,'JMP','ind'); _a(0x20,'JSR','abs')
for op, mn in ((0x00,'BRK'),(0x40,'RTI'),(0x60,'RTS'),(0x08,'PHP'),(0x28,'PLP'),(0x48,'PHA'),(0x68,'PLA'),(0x88,'DEY'),(0xA8,'TAY'),(0xC8,'INY'),(0xE8,'INX'),
               (0xCA,'DEX'),(0x8A,'TXA'),(0x98,'TYA'),(0x9A,'TXS'),(0xAA,'TAX'),(0xBA,'TSX'),(0x18,'CLC'),(0x38,'SEC'),(0x58,'CLI'),(0x78,'SEI'),(0xB8,'CLV'),(0xD8,'CLD'),(0xF8,'SED'),(0xEA,'NOP')):
    _a(op,mn,'imp')
TERMINATORS = {'RTS','RTI','JMP','BRK'}
def decode(rom, base, pc):
    """devolve (mnem, mode, size, operand) ou None se opcode invalido/truncado"""
    o = pc - base
    if o < 0 or o >= len(rom): return None
    e = OPS.get(rom[o])
    if not e: return None
    mn, mode = e; n = MODES[mode]
    if o + n > len(rom): return None
    if n == 1: v = None
    elif n == 2: v = rom[o+1]
    else: v = rom[o+1] | (rom[o+2] << 8)
    if mode == 'rel': v = (pc + 2 + (v - 256 if v > 127 else v)) & 0xFFFF
    return mn, mode, n, v
