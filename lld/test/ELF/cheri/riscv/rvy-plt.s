# REQUIRES: riscv
# RUN: echo '.globl bar, weak; .type bar,@function; .type weak,@function; bar: weak:' > %t1.s

# RUN: llvm-mc -filetype=obj -triple=riscv32 -mattr=+y,+cap-mode -target-abi il32pc64 %t1.s -o %t1.32.o
# RUN: ld.lld -shared %t1.32.o -soname=t1.32.so -m elf32lriscv -o %t1.32.so
# RUN: llvm-mc -filetype=obj -triple=riscv32 -mattr=+y,+cap-mode -target-abi il32pc64 %s -o %t.32.o
# RUN: ld.lld %t.32.o %t1.32.so -z separate-code -o %t.32
# RUN: llvm-readelf -S -s %t.32 | FileCheck --check-prefixes=SEC,NM %s
# RUN: llvm-readobj -r --cap-relocs %t.32 | FileCheck --check-prefix=RELOC32 %s
# RUN: llvm-readelf -x .got.plt %t.32 | FileCheck --check-prefix=GOTPLT32 %s
# RUN: llvm-objdump --no-print-imm-hex -d --no-show-raw-insn %t.32 | FileCheck --check-prefixes=DIS,DIS32 %s

# RUN: llvm-mc -filetype=obj -triple=riscv64 -mattr=+y,+cap-mode -target-abi l64pc128 %t1.s -o %t1.64.o
# RUN: ld.lld -shared %t1.64.o -soname=t1.64.so -m elf64lriscv -o %t1.64.so
# RUN: llvm-mc -filetype=obj -triple=riscv64 -mattr=+y,+cap-mode -target-abi l64pc128 %s -o %t.64.o
# RUN: ld.lld %t.64.o %t1.64.so -z separate-code -o %t.64
# RUN: llvm-readelf -S -s %t.64 | FileCheck --check-prefixes=SEC,NM %s
# RUN: llvm-readobj -r --cap-relocs %t.64 | FileCheck --check-prefix=RELOC64 %s
# RUN: llvm-readelf -x .got.plt %t.64 | FileCheck --check-prefix=GOTPLT64 %s
# RUN: llvm-objdump --no-print-imm-hex -d --no-show-raw-insn %t.64 | FileCheck --check-prefixes=DIS,DIS64 %s

# SEC: .plt PROGBITS {{0*}}00011030

## A canonical PLT has a non-zero st_value. bar and weak are called but their
## addresses are not taken, so a canonical PLT is not necessary.
# NM: {{0*}}00000000 0 FUNC GLOBAL DEFAULT UND bar
# NM: {{0*}}00000000 0 FUNC WEAK   DEFAULT UND weak

# RELOC32:      .rela.plt {
# RELOC32-NEXT:   0x12010 R_RISCV_JUMP_SLOT bar 0x0
# RELOC32-NEXT:   0x12018 R_RISCV_JUMP_SLOT weak 0x0
# RELOC32-NEXT: }
# RELOC32:      __cap_relocs {
# RELOC32-NEXT:   0x12010 CODE - 0x11030 [0x11000-0x12040]
# RELOC32-NEXT:   0x12018 CODE - 0x11030 [0x11000-0x12040]
# RELOC32-NEXT: }
# GOTPLT32:      section '.got.plt'
# GOTPLT32-NEXT: 0x00012000 00000000 00000000 00000000 00000000
# GOTPLT32-NEXT: 0x00012010 00000000 00000000 00000000 00000000

# RELOC64:      .rela.plt {
# RELOC64-NEXT:   0x12020 R_RISCV_JUMP_SLOT bar 0x0
# RELOC64-NEXT:   0x12030 R_RISCV_JUMP_SLOT weak 0x0
# RELOC64-NEXT: }
# RELOC64:      __cap_relocs {
# RELOC64-NEXT:   0x12020 CODE - 0x11030 [0x11000-0x12040]
# RELOC64-NEXT:   0x12030 CODE - 0x11030 [0x11000-0x12040]
# RELOC64-NEXT: }
# GOTPLT64:      section '.got.plt'
# GOTPLT64-NEXT: 0x00012000 00000000 00000000 00000000 00000000
# GOTPLT64-NEXT: 0x00012010 00000000 00000000 00000000 00000000
# GOTPLT64-NEXT: 0x00012020 00000000 00000000 00000000 00000000
# GOTPLT64-NEXT: 0x00012030 00000000 00000000 00000000 00000000

# DIS:      <_start>:
## Direct call
## foo - . = 0x11020-0x11000 = 32
# DIS-NEXT:   11000: auipc ra, 0
# DIS-NEXT:          jalr 32(ra)
## bar@plt - . = 0x11050-0x11008 = 72
# DIS-NEXT:   11008: auipc ra, 0
# DIS-NEXT:          jalr 72(ra)
## bar@plt - . = 0x11050-0x11010 = 64
# DIS-NEXT:   11010: auipc ra, 0
# DIS-NEXT:          jalr 64(ra)
## weak@plt - . = 0x11060-0x11018 = 72
# DIS-NEXT:   11018: auipc ra, 0
# DIS-NEXT:          jalr 72(ra)
# DIS:      <foo>:
# DIS-NEXT:   11020:

# DIS:      Disassembly of section .plt:
# DIS:      <.plt>:
# DIS-NEXT:     auipc t2, 1
# DIS-NEXT:     sub t1, t1, t3
## .got.plt - .plt = 0x12000 - 0x11030 = 4096*1-48
# DIS-NEXT:     ly t3, -48(t2)
# DIS-NEXT:     addi t1, t1, -44
# DIS-NEXT:     yaddi t0, t2, -48
# DIS32-NEXT:   srli t1, t1, 1
# DIS32-NEXT:   ly t0, 8(t0)
# DIS64-NEXT:   ly t0, 16(t0)
# DIS-NEXT:     jr t3
# DIS64-NEXT:   nop

## 32-bit (.got.plt): &.got.plt[bar]-. = 0x12010-0x11050 = 4096*1-64
## 64-bit (.got.plt): &.got.plt[bar]-. = 0x12020-0x11050 = 4096*1-48
# DIS:        11050: auipc t3, 1
# DIS32-NEXT:   ly t3, -64(t3)
# DIS64-NEXT:   ly t3, -48(t3)
# DIS-NEXT:     jalr t1, t3
# DIS-NEXT:     nop

## 32-bit (.got.plt): &.got.plt[weak]-. = 0x12018-0x11060 = 4096*1-72
## 64-bit (.got.plt): &.got.plt[weak]-. = 0x12030-0x11060 = 4096*1-48
# DIS:        11060: auipc t3, 1
# DIS32-NEXT:   ly t3, -72(t3)
# DIS64-NEXT:   ly t3, -48(t3)
# DIS-NEXT:     jalr t1, t3
# DIS-NEXT:     nop

.global _start, foo, bar
.weak weak

.type _start, @function
_start:
  call foo
  call bar
  call bar@plt
  call weak
.size _start, . - _start

## foo is local and non-preemptale, no PLT is generated.
.type foo, @function
foo:
  ret
.size foo, . - foo

