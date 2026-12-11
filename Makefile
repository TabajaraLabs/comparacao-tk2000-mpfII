CA65 ?= ca65
LD65 ?= ld65

all: verify

build/%.bin: disasm/%_v1.01.s disasm/rom.cfg
	@mkdir -p build
	$(CA65) --cpu 6502 $< -o build/$*.o
	$(LD65) -C disasm/rom.cfg build/$*.o -o $@

verify: build/tk2000.bin build/mpf2.bin
	cmp build/tk2000.bin rom/TK2000-I-II.rom && echo "TK2000: remontagem identica byte a byte"
	cmp build/mpf2.bin rom/mpf_ii.rom && echo "MPF-II: remontagem identica byte a byte"
	cd rom && md5sum -c MD5SUMS

diff:
	python3 tools/rom_diff.py rom/mpf_ii.rom rom/TK2000-I-II.rom

regen:
	cd tools && PYTHONPATH=specs python3 gen_disasm.py ../rom/TK2000-I-II.rom specs/tk2000.py ../disasm/tk2000_v1.01.s
	cd tools && PYTHONPATH=specs python3 gen_disasm.py ../rom/mpf_ii.rom specs/mpf2.py ../disasm/mpf2_v1.01.s
